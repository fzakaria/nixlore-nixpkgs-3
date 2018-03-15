From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init Limesuite, SoapySDR
Date: Thu, 15 Mar 2018 03:45:36 +0000
Message-ID: <37020.c373251662@nixpkgs.nixlore.dev>
In-Reply-To: <37020@nixpkgs.nixlore.dev>
References: <37020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37020#issuecomment-373251662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37020&attempt_id=6550af95-47ae-44f3-b349-b6c02b6a3da4)

Attempted: soapysdr, limesuite

Partial log (click to expand)
```
shrinking /nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0/bin/LimeSuiteGUI
shrinking /nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0/bin/LimeUtil
shrinking /nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0/lib/libLimeSuite.so.17.12.0
shrinking /nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0/lib/SoapySDR/modules0.6/libLMS7Support.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0/lib  /nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0/bin 
patching script interpreter paths in /nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0
/nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0/share/Lime/Desktop/install: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0/share/Lime/Desktop/uninstall: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-LimeSuite-17.12.0.drv-0 in /nix/store/06njxrs249qpmbjhpqqc27xiwy5krqj5-LimeSuite-17.12.0...
```
