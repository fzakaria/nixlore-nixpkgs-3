From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.6.0 -> 2.6.1
Date: Fri, 20 Apr 2018 11:26:32 +0000
Message-ID: <39222.c383067317@nixpkgs.nixlore.dev>
In-Reply-To: <39222@nixpkgs.nixlore.dev>
References: <39222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39222#issuecomment-383067317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39222&attempt_id=0ca19004-e5c3-42dc-a807-d40baa668dd1)

Attempted: jbake

Partial log (click to expand)
```
'lib/asm-tree-5.0.3.jar' -> '/nix/store/kkpqknkgb37qr22jnw35hpgcjryiwxxn-jbake-2.6.1/lib/asm-tree-5.0.3.jar'
'lib/asm-5.0.3.jar' -> '/nix/store/kkpqknkgb37qr22jnw35hpgcjryiwxxn-jbake-2.6.1/lib/asm-5.0.3.jar'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kkpqknkgb37qr22jnw35hpgcjryiwxxn-jbake-2.6.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kkpqknkgb37qr22jnw35hpgcjryiwxxn-jbake-2.6.1/lib  /nix/store/kkpqknkgb37qr22jnw35hpgcjryiwxxn-jbake-2.6.1/bin
patching script interpreter paths in /nix/store/kkpqknkgb37qr22jnw35hpgcjryiwxxn-jbake-2.6.1
/nix/store/kkpqknkgb37qr22jnw35hpgcjryiwxxn-jbake-2.6.1/bin/jbake: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/kkpqknkgb37qr22jnw35hpgcjryiwxxn-jbake-2.6.1
checking for references to /build in /nix/store/kkpqknkgb37qr22jnw35hpgcjryiwxxn-jbake-2.6.1...
```
