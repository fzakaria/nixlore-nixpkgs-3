From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.3 -> 18.2.4
Date: Thu, 01 Nov 2018 17:31:32 +0000
Message-ID: <49597.c435119929@nixpkgs.nixlore.dev>
In-Reply-To: <49597@nixpkgs.nixlore.dev>
References: <49597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49597#issuecomment-435119929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49597&attempt_id=70ba3511-d6f3-498c-8e22-f80f0ec995b9)

Attempted: mesa

Partial log (click to expand)
```
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9r3fch8zpwxphvqk9b2wnysnsdvh8zg-mesa-noglu-18.2.4-drivers/lib
patching script interpreter paths in /nix/store/s9r3fch8zpwxphvqk9b2wnysnsdvh8zg-mesa-noglu-18.2.4-drivers
checking for references to /build in /nix/store/s9r3fch8zpwxphvqk9b2wnysnsdvh8zg-mesa-noglu-18.2.4-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/qwrh6kxw7y5sjyqd9xnk4n37agb55y77-mesa-noglu-18.2.4-osmesa
shrinking /nix/store/qwrh6kxw7y5sjyqd9xnk4n37agb55y77-mesa-noglu-18.2.4-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qwrh6kxw7y5sjyqd9xnk4n37agb55y77-mesa-noglu-18.2.4-osmesa/lib
patching script interpreter paths in /nix/store/qwrh6kxw7y5sjyqd9xnk4n37agb55y77-mesa-noglu-18.2.4-osmesa
checking for references to /build in /nix/store/qwrh6kxw7y5sjyqd9xnk4n37agb55y77-mesa-noglu-18.2.4-osmesa...
```
