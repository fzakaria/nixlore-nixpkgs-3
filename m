From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcc: 3.6.0 -> 3.7.0
Date: Fri, 09 Mar 2018 19:56:35 +0000
Message-ID: <36685.c371928432@nixpkgs.nixlore.dev>
In-Reply-To: <36685@nixpkgs.nixlore.dev>
References: <36685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36685#issuecomment-371928432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36685&attempt_id=a987e8d1-bfe8-43ea-9cc9-581053d500cc)

Partial log (click to expand)
```
shrinking /nix/store/5xwjrizy4782acsnrjjfpypif8yjp41n-sdcc-3.7.0/bin/sdasstm8
shrinking /nix/store/5xwjrizy4782acsnrjjfpypif8yjp41n-sdcc-3.7.0/bin/stlcs
shrinking /nix/store/5xwjrizy4782acsnrjjfpypif8yjp41n-sdcc-3.7.0/bin/makebin
shrinking /nix/store/5xwjrizy4782acsnrjjfpypif8yjp41n-sdcc-3.7.0/bin/sdas8051
shrinking /nix/store/5xwjrizy4782acsnrjjfpypif8yjp41n-sdcc-3.7.0/bin/sdastlcs90
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5xwjrizy4782acsnrjjfpypif8yjp41n-sdcc-3.7.0/bin 
patching script interpreter paths in /nix/store/5xwjrizy4782acsnrjjfpypif8yjp41n-sdcc-3.7.0
/nix/store/5xwjrizy4782acsnrjjfpypif8yjp41n-sdcc-3.7.0/share/sdcc/lib/src/pic16/libio/mkmk.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-sdcc-3.7.0.drv-0 in /nix/store/5xwjrizy4782acsnrjjfpypif8yjp41n-sdcc-3.7.0...
```
