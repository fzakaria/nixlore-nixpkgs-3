From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS for Pentesting Overview
Date: Sun, 01 Mar 2020 01:29:13 +0000
Message-ID: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## NixOS for Pentesting
This represents an effort to bring Security and Forensics software to NixOS, so that it can become a viable alternative to projects like Kali Linux and BlackArch.

Expect updates here to any progress we may be making. Contributions  are welcome.

Exploitation
- [ ] <s>[armitage](https://repology.org/project/armitage/information)</s> not maintained
   - [x] <s>[backdoor-factory](https://repology.org/project/backdoor-factory/information)</s> not maintained
   - [ ] [beef-xss](https://repology.org/project/beef-browser-exploitation/information)
   - [x] <s>[cisco-auditing-tool](https://repology.org/project/cisco-auditing-tool/information)</s> not maintained, no upstream source
   - [x] <s>[cisco-global-exploiter](https://repology.org/project/cisco-global-exploiter/information)</s> not maintained, no upstream source
   - [x] <s>[cisco-ocs](https://repology.org/project/cisco-ocs/information)</s> not maintained
   - [x] [cisco-torch](https://repology.org/project/cisco-torch/information)</s> not maintained
   - [x] [commix](https://repology.org/project/commix/information) #177726 @fabaff
   - [x] [crackle](https://repology.org/project/crackle/information) @fortuneteller2k
   - [x] [exploitdb](https://repology.org/project/exploitdb/information) @applePrincess
   - [x] <s>[jboss-autopwn](https://repology.org/project/jboss-autopwn/information)</s> not maintained
   - [x] [linux-exploit-suggester](https://repology.org/project/linux-exploit-suggester/information) #185034 @emilytrau
   - [ ] [maltego-teeth](https://repology.org/project/maltego-teeth/information)
   - [x] [metasploit](https://repology.org/project/metasploit/information) @fabaff
   - [x] [msfpc](https://repology.org/project/msfpc/information)
   - [x] [routersploit](https://repology.org/project/routersploit/information) #177860 @fabaff
   - [x] [set](https://repology.org/project/set/information)
   - [x] <s>[shellnoob](https://repology.org/project/shellnoob/information)</s> not maintained
   - [x] [sqlmap](https://repology.org/project/sqlmap/information) @bennofs
   - [x] [thc-ipv6](https://repology.org/project/thc-ipv6/information) @ajs124
   - [x] [yersinia](https://repology.org/project/yersinia/information)

Forensics
- [ ] [autopsy](https://repology.org/project/autopsy/information)
   - [x] [binwalk-full](https://repology.org/project/python:binwalk-full/information) @k0ral
   - [x] [bulk-extractor](https://repology.org/project/bulk-extractor/information)
   - [x] [capstone](https://repology.org/project/capstone/information) @thoughtpolice @risicle
   - [ ] [cuckoo](https://repology.org/project/cuckoo/information)
   - [x] [dc3dd](https://repology.org/project/dc3dd/information)
   - [x] [ddrescue](https://repology.org/project/ddrescue/information) @fpletz @domenkozar
   - [x] [ddrescueview](https://repology.org/project/ddrescueview/information) @orivej
   - [ ] [dff](https://repology.org/project/dff/information)
   - [x] [distorm3](https://repology.org/project/distorm3/information) @fabaff
   - [x] <s>[dumpzilla](https://repology.org/project/dumpzilla/information)</s> not maintained
   - [x] [ext4magic](https://repology.org/project/ext4magic/information) @rkoe
   - [x] [extundelete](https://repology.org/project/extundelete/information) @domenkozar
   - [x] [galleta](https://repology.org/project/galleta/information)
   - [x] [ghidra](https://repology.org/project/ghidra/information) @roblabla
   - [ ] [guymager](https://repology.org/project/guymager/information)
   - [x] [p0f](https://repology.org/project/p0f/information) @thoughtpolice
   - [x] [pdf-parser](https://repology.org/project/pdf-parser/information) @lightdiscord
   - [x] <s>[pdfid](https://repology.org/project/pdfid/information)</s> not maintained
   - [x] <s>[pdgmail](https://repology.org/project/pdgmail/information)</s> not maintained
   - [x] <s>[peepdf](https://repology.org/project/peepdf/information)</s> not maintained
   - [x] [regripper](https://repology.org/project/regripper/information)
   - [x] [sleuthkit](https://repology.org/project/sleuthkit/information) @gfrascadorio @7c6f434c
   - [x] [volatility](https://repology.org/project/volatility/information) @bosu
   - [ ] [xplico](https://repology.org/project/xplico/information)

Hardware
- [x] [apktool](https://repology.org/project/apktool/information) @offlinehacker
   - [x] [arduino](https://repology.org/project/arduino/information) @antono @auntieNeo @robberer @bjornfor @bergey
   - [x] [bytecode-viewer](https://repology.org/project/bytecode-viewer/information)
   - [x] [dex2jar](https://repology.org/project/dex2jar/information) @makefu
   - [x] [enjarify](https://repology.org/project/enjarify/information) @SuperSandro2000
   - [ ] [sakis3g](https://repology.org/project/sakis3g/information)
   - [ ] [smali](https://repology.org/project/smali/information)

Information Gathering
- [ ] [ace-voip](https://repology.org/project/ace-voip/information)
   - [x] <s>[amap](https://repology.org/project/amap-pentesting/information)</s> not maintained
   - [x] [arp-scan](https://repology.org/project/arp-scan/information) @bjornfor @mikoim @r-burns
   - [x] <s>[automater](https://repology.org/project/tekdefense-automater/information)</s> not maintained
   - [ ] [bing-ip2hosts](https://repology.org/project/bing-ip2hosts/information)
   - [x] [braa](https://repology.org/project/braa/information)
   - [x] <s>[cdpsnarf](https://repology.org/project/cdpsnarf/information)</s> not maintained
   - [ ] [copy-router-config](https://repology.org/project/copy-router-config/information)
   - [x] <s>[dmitry](https://repology.org/project/dmitry/information)</s> not maintained
   - [x] <s>[dnmap](https://repology.org/project/dnmap/information)</s> not maintained
   - [x] [dnsenum](https://repology.org/project/dnsenum/information) @c0bw3b
   - [ ] [dnsmap](https://repology.org/project/dnsmap/information)
   - [x] [dnsrecon](https://repology.org/project/dnsrecon/information) @c0bw3b @fabaff
   - [ ] [dotdotpwn](https://repology.org/project/dotdotpwn/information)
   - [x] [enum4linux](https://repology.org/project/enum4linux/information) @fishi0x01
   - [x] [eyewitness](https://repology.org/project/eyewitness/information) -> we have gowitness
   - [x] [faraday-cli](https://repology.org/project/faraday-cli/information) @fabaff
   - [x] [fierce](https://repology.org/project/fierce/information) @c0bw3b
   - [x] [firewalk](https://repology.org/project/firewalk/information)
   - [ ] [fragroute](https://repology.org/project/fragroute/information)
   - [ ] [fragrouter](https://repology.org/project/fragrouter/information)
   - [ ] [golismero](https://repology.org/project/golismero/information)
   - [ ] [goofile](https://repology.org/project/goofile/information)
   - [x] [hping](https://repology.org/project/hping/information)
   - [ ] [ident-user-enum](https://repology.org/project/ident-user-enum/information)
   - [ ] [lbd](https://repology.org/project/lbd/information)
   - [x] [masscan](https://repology.org/project/masscan/information) @rnhmjoj
   - [x] <s>[nbtscan-unixwiz](https://repology.org/project/nbtscan-unixwiz/information)</s> not maintained
   - [x] [nmap](https://repology.org/project/nmap/information) @thoughtpolice @fpletz
   - [x] [ntopng](https://repology.org/project/ntopng/information) @bjornfor
   - [ ] [osrframework](https://repology.org/project/osrframework/information)
   - [ ] [recon-ng](https://repology.org/project/recon-ng/information)
   - [x] [smbmap](https://repology.org/project/smbmap/information)
   - [ ] [smtp-user-enum](https://repology.org/project/smtp-user-enum/information)
   - [x] [sn0int](https://repology.org/project/sn0int/information) @xrelkd
   - [x] <s>[sparta](https://repology.org/project/sparta/information)</s> not maintained
   - [x] <s>[sslcaudit](https://repology.org/project/sslcaudit/information)</s> not maintained
   - [x] [sslsplit](https://repology.org/project/sslsplit/information) @contrun
   - [x] [sslstrip](https://repology.org/project/sslstrip/information)  #296863 @fabaff
   - [x] [sslyze](https://repology.org/project/sslyze/information) @veehaitch
   - [x] <s>[sublist3r](https://repology.org/project/sublist3r/information)</s> not maintained
   - [x] [theharvester](https://repology.org/project/theharvester/information) @c0bw3b @treemo
   - [x] [testssl](https://repology.org/project/testssl/information) @etu
   - [x] <s>[twofi](https://repology.org/project/twofi/information)</s> not maintained
   - [x] <s>[unicornscan](https://repology.org/project/unicornscan/information)</s> not maintained
   - [ ] [urlcrazy](https://repology.org/project/urlcrazy/information)
   - [x] [wireshark](https://repology.org/project/wireshark/information) @bjornfor @fpletz
   - [ ] [wol-e](https://repology.org/project/wol-e/information)

Maintaining Access
- [ ] [cryptcat](https://repology.org/project/cryptcat/information)
   - [ ] [cymothoa](https://repology.org/project/cymothoa/information)
   - [ ] [dbd](https://repology.org/project/dbd/information)
   - [ ] [dns2tcp](https://repology.org/project/dns2tcp/information)
   - [x] [httptunnel](https://repology.org/project/httptunnel/information) @k0ral
   - [x] <s>[intersect](https://repology.org/project/intersect/information)</s> not maintained
   - [ ] [nishang](https://repology.org/project/nishang/information)
   - [ ] [polenum](https://repology.org/project/polenum/information)
   - [ ] [powersploit](https://repology.org/project/powersploit/information)
   - [x] [pwnat](https://repology.org/project/pwnat/information) @viric
   - [ ] [ridenum](https://repology.org/project/ridenum/information)
   - [ ] [sbd](https://repology.org/project/sbd-netcat/information)
   - [ ] [shellter](https://repology.org/project/shellter/information)
   - [ ] [u3-pwn](https://repology.org/project/u3-pwn/information)
   - [ ] [webshells](https://repology.org/project/webshells/information)
   - [ ] [weevely](https://repology.org/project/weevely/information)
   - [ ] [winexe](https://repology.org/project/winexe/information)

Passwords
- [x] [brutespray](https://repology.org/project/brutespray/information) @ma27
   - [x] [cewl](https://repology.org/project/cewl/information) @elohmeier
   - [x] [chntpw](https://repology.org/project/chntpw/information) @deepfire
   - [x] [cmospwd](https://repology.org/project/cmospwd/information) @t4ccer
   - [x] [creddump](https://repology.org/project/creddump/information) @fishi0x01
   - [x] [crowbar](https://repology.org/project/crowbar/information) @Pamplemousse
   - [x] [crunch](https://repology.org/project/crunch/information) @lnl7
   - [x] <s>[findmyhash](https://repology.org/project/findmyhash/information)</s> not maintained
   - [x] <s>[gpp-decrypt](https://repology.org/project/gpp-decrypt/information)</s> not maintained
   - [x] [hash-identifier](https://repology.org/project/hash-identifier/information) @ethancedwards8
   - [x] [hashcat](https://repology.org/project/hashcat/information) @kierdavis @zimbatm
   - [x] [hashcat-utils](https://repology.org/project/hashcat-utils/information) @fadenb
   - [x] [hcxtools](https://repology.org/project/hcxtools/information) @dywedir
   - [x] [thc-hydra](https://repology.org/project/thc-hydra/information) @offlinehacker
   - [x] [john](https://repology.org/project/john/information) @offlinehacker @matthewbauer
   - [x] [johnny](https://repology.org/project/johnny/information)
   - [ ] [keimpx](https://repology.org/project/keimpx/information)
   - [ ] [maskprocessor](https://repology.org/project/maskprocessor/information)
   - [ ] [multiforcer](https://repology.org/project/multiforcer/information)
   - [x] [ncrack](https://repology.org/project/ncrack/information) @siraben
   - [ ] [oclgausscrack](https://repology.org/project/oclgausscrack/information)
   - [ ] [ophcrack](https://repology.org/project/ophcrack/information)
   - [ ] [pack](https://repology.org/project/pack/information)
   - [x] [patator](https://repology.org/project/python:patator/information) @y0no @SuperSandro2000
   - [x] [phrasendrescher](https://repology.org/project/phrasendrescher/information) @bjornfor
   - [ ] [rainbowcrack](https://repology.org/project/rainbowcrack/information)
   - [ ] [rcracki-mt](https://repology.org/project/rcracki-mt/information)
   - [ ] [rsmangler](https://repology.org/project/rsmangler/information)
   - [x] [seclists](https://repology.org/project/seclists/information)
   - [ ] [sqldict](https://repology.org/project/sqldict/information)
   - [ ] [statsprocessor](https://repology.org/project/statsprocessor/information)
   - [ ] [thc-pptp-bruter](https://repology.org/project/thc-pptp-bruter/information)
   - [x] [truecrack](https://repology.org/project/truecrack/information) @ethancedwards8
   - [ ] <s>[webscarab](https://repology.org/project/webscarab/information) </s> not maintained

Reporting
- [ ] [casefile](https://repology.org/project/casefile/information)
   - [x] [cherrytree](https://repology.org/project/cherrytree/information)
   - [x] <s>[cutycapt](https://repology.org/project/cutycapt/information)</s> not maintained
   - [ ] [dradis](https://repology.org/project/dradis/information)
   - [ ] [magictree](https://repology.org/project/magictree/information)
   - [ ] [metagoofil](https://repology.org/project/metagoofil/information)
   - [x] <s>[nipper-ng](https://repology.org/project/nipper-ng/information))</s> not maintained
   - [ ] [pipal](https://repology.org/project/pipal/information)
   - [x] <s>[rdpy](https://repology.org/project/python:rdpy/information)</s> not maintained

Sniffing & Spoofing
- [x] [bettercap](https://repology.org/project/bettercap/information) @y0no
   - [x] [dnschef](https://repology.org/project/dnschef/information) @gfrascadorio
   - [x] [dsniff](https://repology.org/project/dsniff/information) @symphorien
   - [x] <s>[fiked](https://repology.org/project/fiked/information)</s> not maintained
   - [x] <s>[hamster-sidejack](https://repology.org/project/hamster-sidejack/information)</s> not maintained
   - [x] <s>[hexinject](https://repology.org/project/hexinject/information)</s> not maintained
   - [x] <s>[ismtp](https://repology.org/project/ismtp/information)</s> not maintained
   - [x] <s>[isr-evilgrade](https://repology.org/project/isr-evilgrade/information)</s> not maintained
   - [x] [mitmproxy](https://repology.org/project/mitmproxy/information) @fpletz @kamilchm
   - [x] <s>[ohrwurm](https://repology.org/project/ohrwurm/information)</s> not maintained
   - [x] <s>[protos-sip](https://repology.org/project/protos-sip/information)</s> not maintained
   - [x] <s>[rebind](https://repology.org/project/rebind/information)</s> not maintained
   - [x] [responder](https://repology.org/project/responder/information)
   - [x] [rshijack](https://repology.org/project/rshijack/information) @xrelkd
   - [x] <s>[rtpbreak](https://repology.org/project/rtpbreak/information)</s> not maintained
   - [x] <s>[rtpinsertsound](https://repology.org/project/rtpinsertsound/information)</s> not maintained
   - [x] <s>[rtpmixsound](https://repology.org/project/rtpmixsound/information)</s> not maintained
   - [x] <s>[sctpscan](https://repology.org/project/sctpscan/information)</s> not maintained
   - [x] <s>[siparmyknife](https://repology.org/project/siparmyknife/information)</s> not maintained
   - [x] [sipp](https://repology.org/project/sipp/information)
   - [x] [sipvicious](https://repology.org/project/sipvicious/information) @fabaff
   - [x] [sniffglue](https://repology.org/project/sniffglue/information) @xrelkd
   - [x] <s>[sniffjoke](https://repology.org/project/sniffjoke/information)</s> not maintained
   - [x] <s>[voiphopper](https://repology.org/project/voiphopper/information)</s> not maintained
   - [x] <s>[wifi-honey](https://repology.org/project/wifi-honey/information)</s> not maintained
   - [x] <s>[xspy](https://repology.org/project/xspy/information)</s> not maintained

Stress Testing
- [x] [dhcpig](https://repology.org/project/dhcpig/information) @Tochiaha
   - [ ] [funkload](https://repology.org/project/funkload/information)
   - [ ] [iaxflood](https://repology.org/project/iaxflood/information)
   - [ ] [inundator](https://repology.org/project/inundator/information)
   - [ ] [inviteflood](https://repology.org/project/inviteflood/information)
   - [ ] [ipv6-toolkit](https://repology.org/project/ipv6-toolkit/information)
   - [x] <s>[mdk3](https://repology.org/project/mdk3/information)</s> not maintained
   - [x] [reaverwps](https://repology.org/project/reaver-wps/information) @nico202 @volth
   - [x] [reaverwps-t6x](https://repology.org/project/reaver-t6x/information) @nico202 @volth
   - [x] <s>[rtpflood](https://repology.org/project/rtpflood/information)</s> not maintained
   - [x] [slowhttptest](https://repology.org/project/slowhttptest/information) @fabaff
   - [ ] [t50](https://repology.org/project/t50/information)
   - [ ] [termineter](https://repology.org/project/termineter/information)
   - [ ] [thc-ssl-dos](https://repology.org/project/thc-ssl-dos/information)

Vulnerability Analysis
- [x] <s>[bbqsql](https://repology.org/project/bbqsql/information)</s> not maintained
   - [x] <s>[bed](https://repology.org/project/bed-bruteforce-exploit-detector/information)</s> not maintained
   - [x] [doona](https://repology.org/project/doona/information) @Pamplemousse
   - [x] <s>[hexorbase](https://repology.org/project/hexorbase/information)</s> not maintained, source no longer available
   - [ ] [jsql-injection](https://repology.org/project/jsql-injection/information)
   - [x] [lynis](https://repology.org/project/lynis/information) @ryneeverett
   - [ ] [openvas](https://repology.org/project/openvas/information)
   - [x] <s>[oscanner](https://repology.org/project/oscanner/information)</s> not maintained
   - [x] <s>[powerfuzzer](https://repology.org/project/powerfuzzer/information)</s> not maintained
   - [x] <s>[sfuzz](https://repology.org/project/sfuzz/information)</s> source not available
   - [x] <s>[sidguesser](https://repology.org/project/sidguesser/information)</s> source not available
   - [x] <s>[sqlninja](https://repology.org/project/sqlninja/information)</s> not maintained
   - [x] <s>[sqlsus](https://repology.org/project/sqlsus/information)</s> not maintained
   - [x] <s>[tnscmd10g](https://repology.org/project/tnscmd10g/information)</s> not maintained
   - [x] <s>[unix-privesc-check](https://repology.org/project/unix-privesc-check/information)</s> not maintained
   - [x] [vulnix](https://repology.org/project/vulnix/information) @ckauhaus

Web Applications
- [x] [apache-users](https://repology.org/project/apache-users/information)
   - [x] <s>[arachni](https://repology.org/project/arachni/information)</s> not maintained, superseded by Codename SCNR
   - [x] <s>[blindelephant](https://repology.org/project/blindelephant/information)</s> not maintained, Python 2
   - [x] [burpsuite](https://repology.org/project/burpsuite/information) @bennofs
   - [x] [davtest](https://repology.org/project/davtest/information)
   - [x] <s>[deblaze](https://repology.org/project/deblaze/information)</s> not maintained
   - [x] [dirb](https://repology.org/project/dirb/information) @bennofs
   - [x] <s>[dirbuster](https://repology.org/project/dirbuster/information)</s> not maintained
   - [x] <s>[fimap](https://repology.org/project/fimap/information)</s> not maintained
   - [x] [gobuster](https://repology.org/project/gobuster/information) @Pamplemousse
   - [x] <s>[grabber](https://repology.org/project/grabber/information)</s> not maintained
   - [x] [hurl](https://repology.org/project/hurl-http-requester/information) @eonpatapon
   - [x] [joomscan](https://repology.org/project/joomscan/information)
   - [x] [nikto](https://repology.org/project/nikto/information) @SCOTT-HAMILTON
   - [x] [padbuster](https://repology.org/project/padbuster/information)
   - [ ] [paros](https://repology.org/project/paros/information)
   - [x] [parsero](https://repology.org/project/parsero/information)
   - [x] [plecost](https://repology.org/project/plecost/information)
   - [x] <s>[skipfish](https://repology.org/project/skipfish/information)</s> not maintained
   - [x] <s>[uniscan](https://repology.org/project/uniscan/information)</s> not maintained
   - [x] <s>[w3af](https://repology.org/project/w3af/information)</s> not maintained
   - [x] <s>[webshag](https://repology.org/project/webshag/information)</s> not maintained
   - [x] <s>[webslayer](https://repology.org/project/webslayer/information)</s> not maintained
   - [x] [websploit](https://repology.org/project/websploit/information)
   - [x] [wfuzz](https://repology.org/project/wfuzz/information) @Pamplemousse
   - [x] [whatweb](https://repology.org/project/whatweb/information) @WolfangAukang
   - [x] [wpscan](https://repology.org/project/wpscan/information) @nyanloutre @manveru
   - [x] [xsser](https://repology.org/project/xsser/information)
   - [x] [zap](https://repology.org/project/zaproxy/information) @mogorman

Wireless
- [x] [aircrack-ng](https://repology.org/project/aircrack-ng/information)
   - [x] [asleap](https://repology.org/project/asleap/information) @theHedgehog0
   - [ ] [bluelog](https://repology.org/project/bluelog/information)
   - [ ] [bluepot](https://repology.org/project/bluepot/information)
   - [ ] [blueranger](https://repology.org/project/blueranger/information)
   - [ ] [bluesnarfer](https://repology.org/project/bluesnarfer/information)
   - [x] [bully](https://repology.org/project/bully/information) @edwtjo
   - [x] [cowpatty](https://repology.org/project/cowpatty/information) @nico202 @fabaff
   - [ ] [eapmd5pass](https://repology.org/project/eapmd5pass/information)
   - [ ] [fern-wifi-cracker](https://repology.org/project/fern-wifi-cracker/information)
   - [ ] [freeradius-wpe](https://github.com/brad-anton/freeradius-wpe)
   - [x] <s>[ghost-phisher](https://repology.org/project/ghost-phisher/information)</s> not maintained
   - [ ] <s>[giskismet](https://repology.org/project/giskismet/information)</s> not maintained
   - [x] [gqrx](https://repology.org/project/gqrx/information) @bjornfor
   - [x] <s>[gr-scan](https://repology.org/project/gr-scan/information) </s> not maintained
   - [ ] [hostapd-wpe](https://github.com/OpenSecurityResearch/hostapd-wpe)
   - [x] [kalibrate-hackrf](https://repology.org/project/kalibrate-hackrf/information) @mogorman
   - [x] [kalibrate-rtl](https://repology.org/project/kalibrate-rtl/information) @bjornfor
   - [x] [killerbee](https://repology.org/project/killerbee/information)  https://github.com/NixOS/nixpkgs/pull/282429 @fabaff
   - [x] [kismet](https://repology.org/project/kismet/information)
   - [x] [mfcuk](https://repology.org/project/mfcuk/information) @offlinehacker
   - [x] [mfoc](https://repology.org/project/mfoc/information) @offlinehacker
   - [x] <s>[mfterm](https://repology.org/project/mfterm/information)</s> not maintained
   - [x] [multimon-ng](https://repology.org/project/multimon-ng/information) @markuskowa
   - [x] [pixiewps](https://repology.org/project/pixiewps/information) @nico202
   - [x] [pyrit](https://repology.org/project/pyrit/information) @danielfullmer
   - [x] [redfang](https://repology.org/project/redfang/information) @fortuneteller2k
   - [x] <s>[rtlsdr-scanner](https://repology.org/project/rtlsdr-scanner/information) </s> not maintained
   - [x] <s>[spooftooph](https://repology.org/project/spooftooph/information)</s> not maintained
   - [ ] [wifiphisher](https://repology.org/project/wifiphisher/information)
   - [ ] [wifitap](https://repology.org/project/wifitap/information)
   - [x] [wifite2](https://repology.org/project/wifite2/information) @Lassulus @danielfullmer

Also see: [Are We Hackers Yet?](https://pyrox0.github.io/arewehackersyet/)

## Why?
We live in a digital age where high-tech network attacks are rampant, it's critical to regularly scan for vulnerabilities and undergo penetration testing at least once a year to ensure our security practices are working. The only real way to have solid defensive security is to approach it from the mindset of an offensive attacker.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81418
