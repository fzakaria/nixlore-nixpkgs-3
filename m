From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: 2.17 -> 2.18
Date: Tue, 23 Oct 2018 08:45:55 +0000
Message-ID: <48863.c432154967@nixpkgs.nixlore.dev>
In-Reply-To: <48863@nixpkgs.nixlore.dev>
References: <48863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48863#issuecomment-432154967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48863&attempt_id=8b0ec620-5868-4a78-a3bd-6819cbe07148)

Attempted: units

Partial log (click to expand)
```
/nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/install -c units /nix/store/5dnhsqilkbwpb6nd3p160p32v5jabinp-units-2.18/bin/`echo units|sed 's,x,x,'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5dnhsqilkbwpb6nd3p160p32v5jabinp-units-2.18
shrinking /nix/store/5dnhsqilkbwpb6nd3p160p32v5jabinp-units-2.18/bin/units
gzipping man pages under /nix/store/5dnhsqilkbwpb6nd3p160p32v5jabinp-units-2.18/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dnhsqilkbwpb6nd3p160p32v5jabinp-units-2.18/bin
patching script interpreter paths in /nix/store/5dnhsqilkbwpb6nd3p160p32v5jabinp-units-2.18
checking for references to /build in /nix/store/5dnhsqilkbwpb6nd3p160p32v5jabinp-units-2.18...
/nix/store/5dnhsqilkbwpb6nd3p160p32v5jabinp-units-2.18
```
