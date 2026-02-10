#!/bin/bash
# Configure Pinmux
busybox devmem 0x0c303018 w 0xc458
busybox devmem 0x0c303010 w 0xc400
# Load Drivers
modprobe can
modprobe can_raw
modprobe mttcan
# Bring up interface
ip link set can0 type can bitrate 500000
ip link set can0 up
