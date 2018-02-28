From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.19 -> 4.1.20
Date: Wed, 28 Feb 2018 02:29:09 +0000
Message-ID: <35925.c369099846@nixpkgs.nixlore.dev>
In-Reply-To: <35925@nixpkgs.nixlore.dev>
References: <35925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35925#issuecomment-369099846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35925&attempt_id=863e64a8-92a2-40d3-b873-625bf1343642)

Partial log (click to expand)
```
shrinking /nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20/sbin/nsd-checkzone
shrinking /nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20/sbin/nsd-checkconf
gzipping man pages under /nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20/sbin 
patching script interpreter paths in /nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20
/nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-nsd-4.1.20.drv-0 in /nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20...
moving /nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20/sbin/* to /nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20/bin
/nix/store/4za086gx5nlvf44i0syc2y6lprhh49kz-nsd-4.1.20
```
