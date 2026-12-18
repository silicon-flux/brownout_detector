module brownout_detector (
  
  input wire clk,
  input wire rst_n,
  input wire [7:0] voltage_in,
  input wire [7:0] threshold,
  
  output reg brownout_req
);
  
  
  reg [7:0] lower_limit;
  reg [7:0] upper_limit;
  
  always@(posedge clk or negedge rst_n) begin 
    
    if (!rst_n) begin 
     
      brownout_req <= 0;
      lower_limit <= 0;
      upper_limit <= 0;
    end 
    
    else begin 
      // calculate limits 
      
      lower_limit = threshold -2;
      upper_limit = threshold +2;
      
      // check brownout condition 
      
      if (voltage_in < lower_limit || voltage_in > upper_limit)
        brownout_req <= 1;
      else 
        brownout_req <= 0;
    end 
  end 
endmodule 
