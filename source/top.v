module top(
   input    wire    [7:0]    raw_key,
   input    wire    clk_50M,
   output   wire    da_clk,
   output   wire    [7:0]da_data   
   );

wire rst_n ;
wire clk_125M ;

reg   [10:0]rom_addr ;
wire  [7:0]rom_data_out ;

wire   [7:0]    out_key;

assign da_clk = clk_125M  ;
assign da_data = rom_data_out  ;

reg    [1:0]    mode = 2'b11;
always @(posedge clk_50M)             //²¨ÐÎÇÐ»»
begin
    if (out_key[0])
        mode <= mode + 2'b01;
    else
        mode <= mode;
end

reg    [2:0]    rate = 3'b000;
always @(posedge clk_50M)             //ÆµÂÊÇÐ»»
begin
    if (out_key[1]) begin
        rate <= rate + 3'b001;
        if(rate > 3'b100)
            rate <= 3'b001;
    end
    else begin
        rate <= rate;
    end
end

always @(posedge clk_50M)        //µØÖ·ÒÆ¶¯
begin
    if(rom_addr[7:0] > 8'b1111_0100)
//        rom_addr <= {2'b00,8'b0000_0000};
        rom_addr <= {mode,8'b0000_0000};
//        rom_addr <= rom_addr - 10'b00_1111_1111;
    else
        rom_addr <= rom_addr + rate;
end

key key_get1 (
    .raw_key(raw_key[0]),
    .rst_n(rst_n),
    .clk(clk_50M),
    .back_key(out_key[0])
);

key key_get2 (
    .raw_key(raw_key[1]),
    .rst_n(rst_n),
    .clk(clk_50M),
    .back_key(out_key[1])
);

ad_clock_125m u_pll (
  .clkin1(clk_50M),          // input
  .pll_lock(rst_n),          // output
  .clkout0(clk_125M)         // output
);

wave wave_get (
  .addr(rom_addr[9:0]),           // input [9:0]
  .clk(clk_125M),            // input
  .rst(1'b0),                // input
  .rd_data(rom_data_out)     // output [7:0]
);

endmodule