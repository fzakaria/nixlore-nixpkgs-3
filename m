From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.1 -> 3.6.2
Date: Tue, 27 Feb 2018 05:04:03 +0000
Message-ID: <35706.c368748566@nixpkgs.nixlore.dev>
In-Reply-To: <35706@nixpkgs.nixlore.dev>
References: <35706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35706#issuecomment-368748566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35706&attempt_id=ee1ae7e1-3fcb-425d-b0a7-8ac044cc9632)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-geos-3.6.2.drv-0/geos-3.6.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2
shrinking /nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2/lib/libgeos-3.6.2.so
shrinking /nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2/lib/libgeos_c.so.1.10.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2/lib  /nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2/bin 
patching script interpreter paths in /nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2
/nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-geos-3.6.2.drv-0 in /nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2...
```
