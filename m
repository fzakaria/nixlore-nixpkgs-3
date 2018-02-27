From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Tue, 27 Feb 2018 05:27:17 +0000
Message-ID: <35763.c368752022@nixpkgs.nixlore.dev>
In-Reply-To: <35763@nixpkgs.nixlore.dev>
References: <35763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35763#issuecomment-368752022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35763&attempt_id=de75cd06-7e0a-4734-89a7-1dfe60ea4cdb)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r31p017kd7s11qnmivccnswvdd3c339g-libedit-20170329-3.1/lib 
patching script interpreter paths in /nix/store/r31p017kd7s11qnmivccnswvdd3c339g-libedit-20170329-3.1
checking for references to /tmp/nix-build-libedit-20170329-3.1.drv-0 in /nix/store/r31p017kd7s11qnmivccnswvdd3c339g-libedit-20170329-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/xjam2qlacf3clj1828xdmms2g5q0l7d5-libedit-20170329-3.1-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xjam2qlacf3clj1828xdmms2g5q0l7d5-libedit-20170329-3.1-dev/lib 
patching script interpreter paths in /nix/store/xjam2qlacf3clj1828xdmms2g5q0l7d5-libedit-20170329-3.1-dev
checking for references to /tmp/nix-build-libedit-20170329-3.1.drv-0 in /nix/store/xjam2qlacf3clj1828xdmms2g5q0l7d5-libedit-20170329-3.1-dev...
/nix/store/r31p017kd7s11qnmivccnswvdd3c339g-libedit-20170329-3.1
```
