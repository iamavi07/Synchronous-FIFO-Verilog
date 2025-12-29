module tb_sync_fifo;

    parameter DATA_WIDTH = 8;
    parameter DEPTH = 8;

    reg clk;
    reg rst;
    reg wr_en;
    reg rd_en;
    reg [DATA_WIDTH-1:0] din;

    wire [DATA_WIDTH-1:0] dout;
    wire full;
    wire empty;
    wire almost_full;
    wire almost_empty;

    // DUT instantiation
    sync_fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH),
        .AF_LEVEL(DEPTH-2),
        .AE_LEVEL(2)
    ) dut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty),
        .almost_full(almost_full),
        .almost_empty(almost_empty)
    );

    // Reference model
    reg [DATA_WIDTH-1:0] ref_q[$];

    // Clock
    always #5 clk = ~clk;

    initial begin
        clk   = 0;
        rst   = 1;
        wr_en = 0;
        rd_en = 0;
        din   = 0;

        #20 rst = 0;
        // Write phase
        repeat (DEPTH) begin
            @(posedge clk);
            if (!full) begin
                din   = $random;
                wr_en = 1;
                ref_q.push_back(din);
            end
        end
        wr_en = 0;

        #10;

        // Read phase
        repeat (DEPTH) begin
            @(posedge clk);
            if (!empty) begin
                rd_en = 1;
            end
        end
        rd_en = 0;

        #20;

        if (ref_q.size() == 0)
            $display("? FIFO TEST PASSED");
        else
            $display("? FIFO TEST FAILED");

        $finish;
    end

    // Self-check logic
    always @(posedge clk) begin
        if (rd_en && !empty) begin
            if (dout !== ref_q[0]) begin
                $display("? DATA MISMATCH: expected %0h, got %0h",
                          ref_q[0], dout);
                $finish;
            end
            ref_q.pop_front();
        end
    end

endmodule

