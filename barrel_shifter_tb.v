`timescale 100ns/1ps

module tb();

  reg [3:0] w;
  reg [1:0] sel;
  wire [3:0] q;

  bshift DUT(.w(w) , .sel(sel) , .y(q));
  initial 
    begin
     w = 4'b0001;
      sel = 2'b00;
      #10;
      $display("Input = %b  Sel = %b Output = %b" , w,sel,q);

       sel = 2'b01;
       #10;
      $display("Input = %b  Sel = %b Output = %b" , w,sel,q);

       sel = 2'b10;
       #10;
      $display("Input = %b  Sel = %b Output = %b" , w,sel,q);
      
       sel = 2'b11;
       #10;
      $display("Input = %b  Sel = %b Output = %b" , w,sel,q);

      $finish;
    end

endmodule
