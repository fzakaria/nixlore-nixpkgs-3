From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Sat, 20 Oct 2018 03:46:52 +0000
Message-ID: <48733.c431545634@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-431545634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48733&attempt_id=cdb7dbd7-5b87-478a-8abb-2069abefadd6)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/395wmfssi392mmflp28770cia4kdpc55-mesa-noglu-18.2.3-drivers/lib
patching script interpreter paths in /nix/store/395wmfssi392mmflp28770cia4kdpc55-mesa-noglu-18.2.3-drivers
checking for references to /build in /nix/store/395wmfssi392mmflp28770cia4kdpc55-mesa-noglu-18.2.3-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/7c10yqpqailgxgj9zf1kv51qi89sw969-mesa-noglu-18.2.3-osmesa
shrinking /nix/store/7c10yqpqailgxgj9zf1kv51qi89sw969-mesa-noglu-18.2.3-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7c10yqpqailgxgj9zf1kv51qi89sw969-mesa-noglu-18.2.3-osmesa/lib
patching script interpreter paths in /nix/store/7c10yqpqailgxgj9zf1kv51qi89sw969-mesa-noglu-18.2.3-osmesa
checking for references to /build in /nix/store/7c10yqpqailgxgj9zf1kv51qi89sw969-mesa-noglu-18.2.3-osmesa...
/nix/store/vf5fpham9fak45ihs0pvzd3w8wyhz58m-mesa-noglu-18.2.3
```
