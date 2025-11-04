// tb_thermal_path_lock.v
`timescale 1ns/1ps

module tb_thermal_path_lock;

  reg [7:0] node1_temp, node2_temp, node3_temp;
  wire locked;

  // Instantiate the DUT
  thermal_path_lock dut (
    .node1_temp(node1_temp),
    .node2_temp(node2_temp),
    .node3_temp(node3_temp),
    .locked(locked)
  );

  initial begin
    $dumpfile("thermal_path_lock.vcd");
    $dumpvars(0, tb_thermal_path_lock);

    $display("Time\tNode1\tNode2\tNode3\tLocked");
    $monitor("%0t\t%d\t%d\t%d\t%b", $time, node1_temp, node2_temp, node3_temp, locked);

    // Test sequence
    node1_temp = 30; node2_temp = 35; node3_temp = 40; #100;
    node1_temp = 55; node2_temp = 45; node3_temp = 50; #100;
    node1_temp = 65; node2_temp = 70; node3_temp = 75; #100;
    node1_temp = 80; node2_temp = 85; node3_temp = 90; #100;
    node1_temp = 60; node2_temp = 55; node3_temp = 50; #100;
    node1_temp = 40; node2_temp = 35; node3_temp = 30; #100;

    #100;
    $finish;
  end

endmodule
