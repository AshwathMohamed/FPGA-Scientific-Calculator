package calc_pkg;

    parameter INT_WIDTH  = 44;
    parameter FRAC_WIDTH = 20;
    parameter DATA_WIDTH = INT_WIDTH + FRAC_WIDTH;

    typedef logic signed [DATA_WIDTH-1:0] q44_20_t;

    typedef enum logic [1:0] {
        TYPE_NUMBER   = 2'b00,
        TYPE_OPERATOR = 2'b01,
        TYPE_FUNCTION = 2'b10,
        TYPE_CONTROL  = 2'b11
    } token_type_t;

    typedef struct packed {
        token_type_t t_type;
        logic [3:0]  value;
    } token_t;

    typedef enum logic [3:0] {
        OP_ADD  = 4'h0,
        OP_SUB  = 4'h1,
        OP_MUL  = 4'h2,
        OP_DIV  = 4'h3,
        OP_POW  = 4'h4
    } opcode_t;

    typedef enum logic [3:0] {
        FUNC_SIN  = 4'h0,
        FUNC_COS  = 4'h1,
        FUNC_LOG  = 4'h2,
        FUNC_SQRT = 4'h3
    } func_code_t;

endpackage : calc_pkg