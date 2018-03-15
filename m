From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init Limesuite, SoapySDR
Date: Thu, 15 Mar 2018 04:05:40 +0000
Message-ID: <37020.c373254296@nixpkgs.nixlore.dev>
In-Reply-To: <37020@nixpkgs.nixlore.dev>
References: <37020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37020#issuecomment-373254296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37020&attempt_id=c0ae3443-47df-4bb8-9782-8e1ebdf06afd)

Attempted: soapysdr, limesuite

Partial log (click to expand)
```
shrinking /nix/store/nh05p4dgc1sbrf7v02m8y2plkq4z79zy-LimeSuite-17.12.0/lib/SoapySDR/modules0.6/libLMS7Support.so
shrinking /nix/store/nh05p4dgc1sbrf7v02m8y2plkq4z79zy-LimeSuite-17.12.0/lib/libLimeSuite.so.17.12.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nh05p4dgc1sbrf7v02m8y2plkq4z79zy-LimeSuite-17.12.0/lib  /nix/store/nh05p4dgc1sbrf7v02m8y2plkq4z79zy-LimeSuite-17.12.0/bin
patching script interpreter paths in /nix/store/nh05p4dgc1sbrf7v02m8y2plkq4z79zy-LimeSuite-17.12.0
/nix/store/nh05p4dgc1sbrf7v02m8y2plkq4z79zy-LimeSuite-17.12.0/share/Lime/Desktop/uninstall: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/nh05p4dgc1sbrf7v02m8y2plkq4z79zy-LimeSuite-17.12.0/share/Lime/Desktop/install: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/nh05p4dgc1sbrf7v02m8y2plkq4z79zy-LimeSuite-17.12.0...
/nix/store/jr84qgggfgar257mm6kziazdjwzrwpn7-SoapySDR-0.6.1
/nix/store/nh05p4dgc1sbrf7v02m8y2plkq4z79zy-LimeSuite-17.12.0
```
