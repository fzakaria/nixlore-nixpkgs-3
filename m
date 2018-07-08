From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: 1.1 -> 1.2
Date: Sun, 08 Jul 2018 21:25:39 +0000
Message-ID: <43230.c403318406@nixpkgs.nixlore.dev>
In-Reply-To: <43230@nixpkgs.nixlore.dev>
References: <43230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43230#issuecomment-403318406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43230&attempt_id=56ff01dd-7664-454b-8023-4758ad55cb5f)

Attempted: gf2x

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-gf2x-1.2.drv-0/gf2x-1.2/tests'
make[1]: Leaving directory '/tmp/nix-build-gf2x-1.2.drv-0/gf2x-1.2/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0m4m884ck5cfkhjccfs5lf4xzjr70a60-gf2x-1.2
shrinking /nix/store/0m4m884ck5cfkhjccfs5lf4xzjr70a60-gf2x-1.2/lib/libgf2x.so.1.0.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0m4m884ck5cfkhjccfs5lf4xzjr70a60-gf2x-1.2/lib 
patching script interpreter paths in /nix/store/0m4m884ck5cfkhjccfs5lf4xzjr70a60-gf2x-1.2
checking for references to /tmp/nix-build-gf2x-1.2.drv-0 in /nix/store/0m4m884ck5cfkhjccfs5lf4xzjr70a60-gf2x-1.2...
/nix/store/0m4m884ck5cfkhjccfs5lf4xzjr70a60-gf2x-1.2
```
