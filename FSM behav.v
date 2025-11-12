module lab3_behavioral(
    input [1:0] x,
    input init,
    input clk,
    output reg dispense,
    output reg [1:0] change,
    output reg [1:0] q
);

    reg [1:0] next_q;

    always @ (posedge clk or negedge init) begin
        if(!init) q <= 2'b0;
        else q <= next_q;
    end
	
always @ (*) begin
	dispense = 0;
	change = 2'b00;
	next_q = q;
	
	case(q) 
		2'b00: begin	// 0 nickels
		case(x)
		2'b00: next_q = 2'b00;
		2'b01: next_q = 2'b01;
		2'b10: begin
		  next_q = 2'b00;
		  change = 2'b00; 
		end
		endcase
		end
		
		2'b01: begin	// 1 nickel
		case(x)
		2'b00: next_q = 2'b01;
		2'b01: next_q = 2'b10;
		2'b10: begin
		  next_q = 2'b00;
		  change = 2'b01;
		end
		endcase
		end
		
		2'b10: begin	// 2 nickels
		case(x)
		2'b00: begin
		  dispense = 1;
	          next_q = 2'b00;
		  end
		2'b01: begin
		  next_q = 2'b10;
		  change = 2'b01;
		  end
		2'b10: begin
		  next_q = 2'b00;
		  change = 2'b10;
		end
		endcase
		end
	
	default: next_q = 2'b00;
	endcase
	end
    //Your code here

    
endmodule