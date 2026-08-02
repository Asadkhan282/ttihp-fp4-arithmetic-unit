module fp4_top (
    input  wire        clk,
    input  wire        rst,
    input  wire        op,
    input  wire        valid_in,
    input  wire [3:0]  a,
    input  wire [3:0]  b,
    output reg  [3:0]  result,
    output reg         valid_out
);
    wire [3:0] mul_result, add_result;
    wire       mul_valid,  add_valid;

    fp4_mul u_mul (.clk(clk),.rst(rst),.valid_in(valid_in),
                   .a(a),.b(b),.result(mul_result),.valid_out(mul_valid));
    fp4_add u_add (.clk(clk),.rst(rst),.valid_in(valid_in),
                   .a(a),.b(b),.result(add_result),.valid_out(add_valid));

    reg op_d1, op_d2;
    always @(posedge clk) begin
        if (rst) begin op_d1 <= 0; op_d2 <= 0; end
        else     begin op_d1 <= op; op_d2 <= op_d1; end
    end
    always @(posedge clk) begin
        if (rst) begin result <= 4'h0; valid_out <= 1'b0; end
        else begin
            result    <= op_d2 ? add_result : mul_result;
            valid_out <= op_d2 ? add_valid  : mul_valid;
        end
    end
endmodule