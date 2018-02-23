From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] softether module: fix dataDir option
Date: Fri, 23 Feb 2018 08:44:02 +0000
Message-ID: <35343.c367945944@nixpkgs.nixlore.dev>
In-Reply-To: <35343@nixpkgs.nixlore.dev>
References: <35343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35343#issuecomment-367945944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35343&attempt_id=103bd401-3020-40fb-bac1-3b24fe16447f)

Partial log (click to expand)
```
shrinking /nix/store/pl0dhyd5r8pnwm4zzvglcf8qj26l3x2d-softether-4.25/var/lib/softether/vpncmd/vpncmd
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pl0dhyd5r8pnwm4zzvglcf8qj26l3x2d-softether-4.25/bin 
patching script interpreter paths in /nix/store/pl0dhyd5r8pnwm4zzvglcf8qj26l3x2d-softether-4.25
/nix/store/pl0dhyd5r8pnwm4zzvglcf8qj26l3x2d-softether-4.25/bin/vpnserver: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/pl0dhyd5r8pnwm4zzvglcf8qj26l3x2d-softether-4.25/bin/vpnbridge: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/pl0dhyd5r8pnwm4zzvglcf8qj26l3x2d-softether-4.25/bin/vpnclient: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/pl0dhyd5r8pnwm4zzvglcf8qj26l3x2d-softether-4.25/bin/vpncmd: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-softether-4.25.drv-0 in /nix/store/pl0dhyd5r8pnwm4zzvglcf8qj26l3x2d-softether-4.25...
/nix/store/pl0dhyd5r8pnwm4zzvglcf8qj26l3x2d-softether-4.25
```
