`timescale 1ns/1ps
import calc_pkg::*;

module alu_core_fsm (
    input  logic        clk,
    input  logic        rst_n,
    
    input  token_t      token_in,
    input  logic        token_valid,
    input  logic        start_eval,
    
    output q44_20_t     final_result,
    output logic        result_valid
);

    token_t infix_buffer   [0:599];
    token_t postfix_buffer [0:599];
    logic [9:0] write_ptr;
    
    typedef enum logic [2:0] {
        STATE_IDLE,
        STATE_BUFFERING,
        STATE_INFIX_TO_POSTFIX,
        STATE_EVALUATE_POSTFIX,
        STATE_TAYLOR_SERIES,
        STATE_OUTPUT_READY
    } alu_state_t;

    alu_state_t current_state, next_state;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            current_state <= STATE_IDLE;
            write_ptr <= '0;
        end else begin
            current_state <= next_state;
            
            if (current_state == STATE_BUFFERING && token_valid) begin
                infix_buffer[write_ptr] <= token_in;
                write_ptr <= write_ptr + 1;
            end
        end
    end

    always_comb begin
        next_state = current_state;
        
        case (current_state)
            STATE_IDLE: begin
                if (token_valid) next_state = STATE_BUFFERING;
            end
            
            STATE_BUFFERING: begin
                if (start_eval) next_state = STATE_INFIX_TO_POSTFIX;
            end
            
            STATE_INFIX_TO_POSTFIX: begin
                next_state = STATE_EVALUATE_POSTFIX;
            end
            
            STATE_EVALUATE_POSTFIX: begin
                next_state = STATE_OUTPUT_READY;
            end
            
            STATE_TAYLOR_SERIES: begin
                next_state = STATE_EVALUATE_POSTFIX;
            end
            
            STATE_OUTPUT_READY: begin
                next_state = STATE_IDLE;
            end
        endcase
    end

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            result_valid <= 1'b0;
            final_result <= '0;
        end else if (current_state == STATE_OUTPUT_READY) begin
            result_valid <= 1'b1;
        end else begin
            result_valid <= 1'b0;
        end
    end

endmodule