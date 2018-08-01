From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 19:52:57 +0000
Message-ID: <44308.c409700368@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-409700368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=75f533b9-9a67-4dc4-a780-5a3997350c63)

Attempted: libapparmor, libgcrypt, libtasn1, llvm, lzip, polkit

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7961sgg5mkpvq4j54rrs0vj2jf2avscz-polkit-0.113/lib
patching script interpreter paths in /nix/store/7961sgg5mkpvq4j54rrs0vj2jf2avscz-polkit-0.113
checking for references to /build in /nix/store/7961sgg5mkpvq4j54rrs0vj2jf2avscz-polkit-0.113...
/nix/store/4f33i5440pck8gm0kzrrj2xkhlv3c2lv-libapparmor-2.12.0
/nix/store/xxvmr0g07365x1qf3c63js5jmww69f5z-libgcrypt-1.8.3
/nix/store/x2kvwzr2s5a8k37mshi9xc5sq8l4z9mv-libtasn1-4.13
/nix/store/lzb04v1qrjnjp9kfjacfvndv50nxcszr-llvm-5.0.2
/nix/store/zgcy0qk34hhp7g4vvxs9yvwxf87pkmnc-lzip-1.20
/nix/store/xg6jdh4b5824a7m8k1czcdmqcdx5lp45-polkit-0.113-bin
```
