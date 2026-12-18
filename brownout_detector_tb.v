module tb ();
reg clk,rst_n;
reg [7:0] voltage_in;
reg [7:0] threshold;

wire brownout_req;

brownout_detector dut (.*);

initial begin 
clk = 1'b0;
forever #5 clk = ~clk;
end 

initial begin 
rst_n = 0;
#10;
rst_n = 1;
#5;

threshold = 100;
voltage_in = 95;
$display(" brownout_req=%b",brownout_req);
#10;

threshold = 100;
voltage_in = 100;
#10;

threshold = 100;
voltage_in = 98;

#75;
$finish;
 
end

initial begin 
$dumpfile ("dump.vcd");
$dumpvars (1);
end 
endmodule 

