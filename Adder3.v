

module top_module
( 
    input [2:0] a, b,
    input cin,
    output [2:0] cout,
    output [2:0] sum 
);
    wire c0,c1,c2;
    fadd inst_1(a[0],b[0],cin,sum[0],c0);
    fadd inst_2(a[1],b[1],c0,sum[1],c1);
    fadd inst_3(a[2],b[2],c1,sum[2],c2);
    assign cout={c2,c1,c0};

endmodule
module fadd
(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum = a^b^cin;
    assign cout = (a&b)|(b&cin)|(cin&a);
endmodule
    
        
