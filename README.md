Hotspot station
===============

Use case
--------
* The router connects an Ethernet-enabled device to a mobile hotspot via Wi-Fi.

Hardware
--------
* MikroTik RBmAP2nD

System
------
* RouterOS 7.23

Ports
-----
* wlan1:  WAN
* ether1: LAN
* ether2: LAN

WAN router interface
--------------------
* dynamic configuration via DHCP client

LAN router interface
--------------------
* static: 192.168.77.1/24

LAN device interface
--------------------
* dynamic configuration via DHCP server (address, mask, gateway, dns, ntp)

Backup configuration
--------------------
* /export compact terse show-sensitive file=hotspot-station
* /system backup save dont-encrypt=yes name=hotspot-station
