From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 21:40:59 +0000
Message-ID: <48124.c428362713@nixpkgs.nixlore.dev>
In-Reply-To: <48124@nixpkgs.nixlore.dev>
References: <48124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48124#issuecomment-428362713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48124&attempt_id=b090e35d-d052-4e6d-99a8-3ac7c0b2c5e9)

Attempted: net_snmp

Partial log (click to expand)
```
gzipping man pages under /nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3/lib  /nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3/bin  /nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3/sbin
patching script interpreter paths in /nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3
/nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3/bin/net-snmp-create-v3-user: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3/bin/net-snmp-config: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3/bin/mib2c-update: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3...
moving /nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3/sbin/* to /nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3/bin
/nix/store/7pkaikhq8188yccmppvmcsdsp90ynhni-net-snmp-5.7.3
```
