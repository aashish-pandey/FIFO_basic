module fifo_tb;

    parameter DEPTH = 8;
    parameter WIDTH = 8;

    logic clk;
    logic rst;

    logic w_en;
    logic r_en;

    logic [WIDTH-1:0] din;
    logic [WIDTH-1:0] dout;

    logic full;
    logic empty;


    fifo #(
        .DEPTH(DEPTH),
        .WIDTH(WIDTH)
    ) DUT (
        .clk(clk),
        .rst(rst),
        .w_en(w_en),
        .r_en(r_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

  
    always #5 clk = ~clk;
    

    initial begin
        clk = 0;
        rst = 1;
        w_en = 0;
        r_en = 0;
        din = 0;
        #12;
        rst = 0;

        repeat(5) begin
            @(posedge clk);
            w_en = 1;
            din = din + 1;
            $display("write = %0d", din);
        end

        @(posedge clk);
        w_en = 0;

        repeat(5) begin
            @(posedge clk);
            r_en = 1;
            $display("dout = %0d", dout);
            
        end

        @(posedge clk);
        r_en = 0;

        $finish;

    end

endmodule