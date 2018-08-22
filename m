From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilv: 0.24.2 -> 0.24.4
Date: Wed, 22 Aug 2018 10:20:56 +0000
Message-ID: <44743.c414985262@nixpkgs.nixlore.dev>
In-Reply-To: <44743@nixpkgs.nixlore.dev>
References: <44743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44743#issuecomment-414985262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44743&attempt_id=1677dfda-2447-42bd-90d2-9fdb9a6a0ec3)

Attempted: lilv

Partial log (click to expand)
```
shrinking /nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4/bin/lv2info
shrinking /nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4/bin/lilv-bench
shrinking /nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4/bin/lv2bench
shrinking /nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4/bin/lv2ls
gzipping man pages under /nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4/lib  /nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4/bin
patching script interpreter paths in /nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4
checking for references to /build in /nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4...
/nix/store/vdz9h25jvc1yw5x432zcagzg7bfkadd4-lilv-0.24.4
```
