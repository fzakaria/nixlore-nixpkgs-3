From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: 2.0.3 -> 2.0.4
Date: Thu, 23 Aug 2018 17:25:47 +0000
Message-ID: <45385.c415501464@nixpkgs.nixlore.dev>
In-Reply-To: <45385@nixpkgs.nixlore.dev>
References: <45385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45385#issuecomment-415501464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45385&attempt_id=f2a70402-073e-48c8-9b12-722d2afd4ae6)

Attempted: cryptsetup

Partial log (click to expand)
```
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/0kn9vyihyc4yang5c90scssv827zan2d-cryptsetup-2.0.4-dev/lib
patching script interpreter paths in /nix/store/0kn9vyihyc4yang5c90scssv827zan2d-cryptsetup-2.0.4-dev
checking for references to /build in /nix/store/0kn9vyihyc4yang5c90scssv827zan2d-cryptsetup-2.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/0as5agrz89k36v0k0y06kfb0z81712w1-cryptsetup-2.0.4-man
gzipping man pages under /nix/store/0as5agrz89k36v0k0y06kfb0z81712w1-cryptsetup-2.0.4-man/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0as5agrz89k36v0k0y06kfb0z81712w1-cryptsetup-2.0.4-man
checking for references to /build in /nix/store/0as5agrz89k36v0k0y06kfb0z81712w1-cryptsetup-2.0.4-man...
/nix/store/p6csqqsb9fsmxj83hhd81gaggq685iii-cryptsetup-2.0.4
```
