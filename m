From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks: point to udisks2
Date: Sat, 24 Feb 2018 22:37:24 +0000
Message-ID: <35492.c368265814@nixpkgs.nixlore.dev>
In-Reply-To: <35492@nixpkgs.nixlore.dev>
References: <35492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35492#issuecomment-368265814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35492&attempt_id=21692bc5-4306-4a07-b582-da7239992df0)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8jq3l052xb6nhyqls96ya7w26b6yka8r-spacefm-1.0.5/bin 
patching script interpreter paths in /nix/store/8jq3l052xb6nhyqls96ya7w26b6yka8r-spacefm-1.0.5
/nix/store/8jq3l052xb6nhyqls96ya7w26b6yka8r-spacefm-1.0.5/bin/spacefm-installer: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-spacefm-1.0.5.drv-0 in /nix/store/8jq3l052xb6nhyqls96ya7w26b6yka8r-spacefm-1.0.5...
Wrapping program /nix/store/8jq3l052xb6nhyqls96ya7w26b6yka8r-spacefm-1.0.5/bin/spacefm-installer
Wrapping program /nix/store/8jq3l052xb6nhyqls96ya7w26b6yka8r-spacefm-1.0.5/bin/spacefm-auth
Wrapping program /nix/store/8jq3l052xb6nhyqls96ya7w26b6yka8r-spacefm-1.0.5/bin/spacefm
/nix/store/8jq3l052xb6nhyqls96ya7w26b6yka8r-spacefm-1.0.5
/nix/store/c6n87zp110q7cb0rx5cjdj0zl2s24y6l-udisks-2.1.6
/nix/store/26vnh3cjbj2icchfpsqi9wqgwcp35yb0-udisks-glue-1.3.5
```
