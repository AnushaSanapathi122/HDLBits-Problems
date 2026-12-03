module top_module 
    (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum
);
    wire c0,c1,c2,c3;
    FA inst_1(x[0],y[0],1'b0,sum[0],c0);
    FA inst_2(x[1],y[1],c0,sum[1],c1);
    FA inst_3(x[2],y[2],c1,sum[2],c2);
    FA inst_4(x[3],y[3],c2,sum[3],c3);
    assign sum = {c3, sum[3:0]};

endmodule

module FA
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
