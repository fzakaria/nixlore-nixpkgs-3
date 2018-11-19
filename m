From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdupes: 1.11 -> 1.11.1
Date: Mon, 19 Nov 2018 20:57:47 +0000
Message-ID: <50725.c440039176@nixpkgs.nixlore.dev>
In-Reply-To: <50725@nixpkgs.nixlore.dev>
References: <50725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50725#issuecomment-440039176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50725&attempt_id=08fff6b8-6a0b-4d36-a5ec-5778940030d0)

Attempted: jdupes

Partial log (click to expand)
```
install  -m 0644                jdupes.1 /nix/store/2qfj7kpjjicfahsizzdf87rj3s5adlml-jdupes-1.11.1/share/man/man1/jdupes.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2qfj7kpjjicfahsizzdf87rj3s5adlml-jdupes-1.11.1
shrinking /nix/store/2qfj7kpjjicfahsizzdf87rj3s5adlml-jdupes-1.11.1/bin/jdupes
gzipping man pages under /nix/store/2qfj7kpjjicfahsizzdf87rj3s5adlml-jdupes-1.11.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qfj7kpjjicfahsizzdf87rj3s5adlml-jdupes-1.11.1/bin
patching script interpreter paths in /nix/store/2qfj7kpjjicfahsizzdf87rj3s5adlml-jdupes-1.11.1
checking for references to /build in /nix/store/2qfj7kpjjicfahsizzdf87rj3s5adlml-jdupes-1.11.1...
/nix/store/2qfj7kpjjicfahsizzdf87rj3s5adlml-jdupes-1.11.1
```
