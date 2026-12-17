module hastb;
reg A,B;
wire sum,carry;
has uut(.A(A),.B(B),.sum(sum),.carry(carry));
initial begin
 #10
 A=0;B=0; #10;
 A=0;B=1; #10;
 A=1;B=0; #10;
 A=1;B=1; #10;
#10;
end
endmodule