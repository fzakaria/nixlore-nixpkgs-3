From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.6 -> 2.4.8
Date: Tue, 27 Feb 2018 03:36:44 +0000
Message-ID: <35720.c368736576@nixpkgs.nixlore.dev>
In-Reply-To: <35720@nixpkgs.nixlore.dev>
References: <35720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35720#issuecomment-368736576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35720&attempt_id=90e65d4a-64d7-41a0-9006-1f23d3652ae9)

Partial log (click to expand)
```
'igv.sh' -> '/nix/store/3vwg5hpprkm3v345fy05gxdjicfakql7-igv-2.4.8/share/igv.sh'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3vwg5hpprkm3v345fy05gxdjicfakql7-igv-2.4.8
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3vwg5hpprkm3v345fy05gxdjicfakql7-igv-2.4.8/bin 
patching script interpreter paths in /nix/store/3vwg5hpprkm3v345fy05gxdjicfakql7-igv-2.4.8
/nix/store/3vwg5hpprkm3v345fy05gxdjicfakql7-igv-2.4.8/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/3vwg5hpprkm3v345fy05gxdjicfakql7-igv-2.4.8/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-igv-2.4.8.drv-0 in /nix/store/3vwg5hpprkm3v345fy05gxdjicfakql7-igv-2.4.8...
/nix/store/3vwg5hpprkm3v345fy05gxdjicfakql7-igv-2.4.8
```
