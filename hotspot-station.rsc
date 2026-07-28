# 2026-07-28 22:50:22 by RouterOS 7.23.2
#
# model = RBmAP2nD
/interface bridge add admin-mac=74:4D:28:AC:7E:45 auto-mac=no name=bridge1-lan protocol-mode=none
/interface ethernet set [ find default-name=ether1 ] name=ether1-lan
/interface ethernet set [ find default-name=ether2 ] name=ether2-lan
/interface list add name=wan
/interface list add name=lan
/interface wireless security-profiles set [ find default=yes ] supplicant-identity=MikroTik
/interface wireless security-profiles add authentication-types=wpa2-psk mode=dynamic-keys name=profile1-hotspot supplicant-identity="" wpa2-pre-shared-key=hotspot-psk
/interface wireless set [ find default-name=wlan1 ] band=2ghz-b/g/n channel-width=20/40mhz-Ce country="czech republic" disabled=no frequency=auto name=wlan1-sta-2ghz-wan security-profile=profile1-hotspot ssid=hotspot-ssid wireless-protocol=802.11 wmm-support=enabled
/ip pool add name=pool1-lan ranges=192.168.77.200-192.168.77.220
/ip dhcp-server add address-pool=pool1-lan interface=bridge1-lan lease-time=15m name=server1-lan
/interface bridge port add bridge=bridge1-lan interface=ether1-lan
/interface bridge port add bridge=bridge1-lan interface=ether2-lan
/ip neighbor discovery-settings set discover-interface-list=lan
/ipv6 settings set disable-ipv6=yes
/interface list member add interface=wlan1-sta-2ghz-wan list=wan
/interface list member add interface=bridge1-lan list=lan
/ip address add address=192.168.77.1/24 interface=bridge1-lan network=192.168.77.0
/ip cloud set update-time=no
/ip dhcp-client
# Interface not active
add interface=wlan1-sta-2ghz-wan name=client1 use-peer-ntp=no
/ip dhcp-server network add address=192.168.77.0/24 dns-server=192.168.77.1 gateway=192.168.77.1 netmask=24 ntp-server=192.168.77.1
/ip dns set allow-remote-requests=yes
/ip firewall address-list add address=0.0.0.0/0 comment=all list=public-servers-dhcp
/ip firewall address-list add address=0.0.0.0/0 comment=all list=public-servers-dns
/ip firewall address-list add address=195.113.144.201 comment=tik.cesnet.cz list=public-servers-ntp
/ip firewall address-list add address=195.113.144.238 comment=tak.cesnet.cz list=public-servers-ntp
/ip firewall address-list add address=192.168.77.0/24 comment="user devices" list=private-allowed-internet
/ip firewall address-list add address=0.0.0.0/0 comment=all list=public-clients-management
/ip firewall filter add action=accept chain=input comment="WAN DNS client UDP/53 [in]" dst-port=!53 in-interface-list=wan protocol=udp src-address-list=public-servers-dns src-port=53
/ip firewall filter add action=accept chain=output comment="WAN DNS client UDP/53 [out]" dst-address-list=public-servers-dns dst-port=53 out-interface-list=wan protocol=udp src-port=!53
/ip firewall filter add action=accept chain=input comment="WAN DNS client TCP/53 [in]" dst-port=!53 in-interface-list=wan protocol=tcp src-address-list=public-servers-dns src-port=53
/ip firewall filter add action=accept chain=output comment="WAN DNS client TCP/53 [out]" dst-address-list=public-servers-dns dst-port=53 out-interface-list=wan protocol=tcp src-port=!53
/ip firewall filter add action=accept chain=input comment="WAN DHCP client UDP/68 [in]" dst-port=68 in-interface-list=wan protocol=udp src-address-list=public-servers-dhcp src-port=67
/ip firewall filter add action=accept chain=output comment="WAN DHCP client UDP/68 [out]" dst-address-list=public-servers-dhcp dst-port=67 out-interface-list=wan protocol=udp src-port=68
/ip firewall filter add action=accept chain=input comment="WAN NTP client UDP/123 [in]" dst-port=123 in-interface-list=wan protocol=udp src-address-list=public-servers-ntp src-port=123
/ip firewall filter add action=accept chain=output comment="WAN NTP client UDP/123 [out]" dst-address-list=public-servers-ntp dst-port=123 out-interface-list=wan protocol=udp src-port=123
/ip firewall filter add action=accept chain=input comment="WAN HTTP server TCP/80 [in]" dst-port=80 protocol=tcp src-address-list=public-clients-management
/ip firewall filter add action=accept chain=output comment="WAN HTTP server TCP/80 [out]" dst-address-list=public-clients-management protocol=tcp src-port=80
/ip firewall filter add action=accept chain=input comment="LAN ALL [in]" in-interface-list=lan
/ip firewall filter add action=accept chain=output comment="LAN ALL [out]" out-interface-list=lan
/ip firewall filter add action=drop chain=input comment="Drop & Log [in]" log=yes log-prefix=DROP
/ip firewall filter add action=drop chain=output comment="Drop & Log [out]" log=yes log-prefix=DROP
/ip firewall filter add action=accept chain=forward comment="WAN->LAN ALL [fwd]" connection-state=established dst-address-list=private-allowed-internet in-interface-list=wan out-interface-list=lan
/ip firewall filter add action=accept chain=forward comment="WAN<-LAN ALL [fwd]" in-interface-list=lan out-interface-list=wan src-address-list=private-allowed-internet
/ip firewall filter add action=drop chain=forward comment="Drop & Log [fwd]" log=yes log-prefix=DROP
/ip firewall nat add action=masquerade chain=srcnat out-interface=wlan1-sta-2ghz-wan
/ip firewall service-port set ftp disabled=yes
/ip firewall service-port set tftp disabled=yes
/ip firewall service-port set h323 disabled=yes
/ip firewall service-port set sip disabled=yes
/ip firewall service-port set pptp disabled=yes
/ip service set ftp disabled=yes
/ip service set ssh address=192.168.77.0/24
/ip service set telnet disabled=yes
/ip service set www address=0.0.0.0/0
/ip service set winbox address=192.168.77.0/24
/ip service set api disabled=yes
/ip service set api-ssl disabled=yes
/system clock set time-zone-autodetect=no time-zone-name=Europe/Prague
/system identity set name=Hotspot-station
/system logging add topics=wireless
/system logging add topics=dhcp
/system ntp client set enabled=yes
/system ntp server set enabled=yes
/system ntp client servers add address=195.113.144.201
/system ntp client servers add address=195.113.144.238
/tool mac-server set allowed-interface-list=none
/tool mac-server mac-winbox set allowed-interface-list=lan
/tool mac-server ping set enabled=no
