module key
#(
    parameter count_max = 20'd999_999
)
(
    input    wire    clk,
    input    wire    rst_n,
    input    wire    raw_key,

    output   reg     back_key
   );

reg    [19:0]    count_20;

always@(posedge clk or negedge rst_n)
    if(rst_n == 1'b0)
        count_20 <= 20'b0;
    else    if(raw_key == 1'b0)
        count_20 <= 20'b0;
    else    if(count_20 == count_max && raw_key == 1'b1)
        count_20 <= count_20;
    else
        count_20 <= count_20 + 1'b1;

always@(posedge clk or negedge rst_n)
    if(rst_n == 1'b0)
        back_key <= 1'b0;
    else    if(count_20 == count_max - 1'b1)
        back_key <= 1'b1;
    else
        back_key <= 1'b0;

//always@(posedge clk or negedge rst_n)
//    back_key <= 1'b1;

endmodule