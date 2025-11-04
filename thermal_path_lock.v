// thermal_path_lock.v (with clear visible propagation delay)
module thermal_path_lock (
    input clk,
    input reset,
    input [7:0] heat_source_temp,
    output reg locked,
    output reg [7:0] node1_temp,
    output reg [7:0] node2_temp,
    output reg [7:0] node3_temp
);

    parameter THRESHOLD = 8'd60;

    reg [7:0] avg_temp;
    integer delay_cnt1 = 0;
    integer delay_cnt2 = 0;
    integer delay_cnt3 = 0;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            node1_temp <= 8'd25;
            node2_temp <= 8'd25;
            node3_temp <= 8'd25;
            locked <= 0;
            delay_cnt1 <= 0;
            delay_cnt2 <= 0;
            delay_cnt3 <= 0;
        end else begin
            // Node1 responds almost instantly
            if (delay_cnt1 == 1) begin
                node1_temp <= node1_temp + ((heat_source_temp - node1_temp) / 2);
                delay_cnt1 <= 0;
            end else delay_cnt1 <= delay_cnt1 + 1;

            // Node2 reacts slower (every 5 cycles)
            if (delay_cnt2 == 5) begin
                node2_temp <= node2_temp + ((node1_temp - node2_temp) / 2);
                delay_cnt2 <= 0;
            end else delay_cnt2 <= delay_cnt2 + 1;

            // Node3 reacts even slower (every 10 cycles)
            if (delay_cnt3 == 10) begin
                node3_temp <= node3_temp + ((node2_temp - node3_temp) / 2);
                delay_cnt3 <= 0;
            end else delay_cnt3 <= delay_cnt3 + 1;

            // Average temperature
            avg_temp <= (node1_temp + node2_temp + node3_temp) / 3;

            // Lock logic
            if ((node1_temp >= THRESHOLD) ||
                (node2_temp >= THRESHOLD) ||
                (node3_temp >= THRESHOLD) ||
                (avg_temp >= THRESHOLD))
                locked <= 1;
            else
                locked <= 0;
        end
    end
endmodule
