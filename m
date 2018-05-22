From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: 0.36, 0.38 and 0.40 update point releases
Date: Tue, 22 May 2018 10:44:54 +0000
Message-ID: <40873.c390946305@nixpkgs.nixlore.dev>
In-Reply-To: <40873@nixpkgs.nixlore.dev>
References: <40873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40873#issuecomment-390946305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40873&attempt_id=45661c0a-1d8e-4533-aa8d-7efc1a33f238)

Attempted: vala_0_36, vala_0_40

Partial log (click to expand)
```
Patching '/nix/store/grzhs35bp0y6zkhg1zckyapjpnxsy21g-vala-0.40.6/lib/pkgconfig/vapigen.pc' includedir to output /nix/store/grzhs35bp0y6zkhg1zckyapjpnxsy21g-vala-0.40.6
gzipping man pages under /nix/store/grzhs35bp0y6zkhg1zckyapjpnxsy21g-vala-0.40.6/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/grzhs35bp0y6zkhg1zckyapjpnxsy21g-vala-0.40.6/lib  /nix/store/grzhs35bp0y6zkhg1zckyapjpnxsy21g-vala-0.40.6/bin
patching script interpreter paths in /nix/store/grzhs35bp0y6zkhg1zckyapjpnxsy21g-vala-0.40.6
/nix/store/grzhs35bp0y6zkhg1zckyapjpnxsy21g-vala-0.40.6/bin/vala-gen-introspect-0.40: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/s0499qxk4jqcjaz5dhb9y7ngwsqhxc3l-vala-0.40.6-devdoc
/nix/store/a0pwmxhirdl77p6vnklzr986iamc838r-vala-0.36.13
/nix/store/grzhs35bp0y6zkhg1zckyapjpnxsy21g-vala-0.40.6
```
