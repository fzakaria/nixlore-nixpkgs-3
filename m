From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.02 -> 2.13.03
Date: Wed, 28 Feb 2018 02:13:17 +0000
Message-ID: <35916.c369096989@nixpkgs.nixlore.dev>
In-Reply-To: <35916@nixpkgs.nixlore.dev>
References: <35916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35916#issuecomment-369096989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35916&attempt_id=1d60ef6c-18eb-4503-8332-8b612e68b10e)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nppkg7zibkkfdsccavaxljl7x1svxvhj-nasm-2.13.03
shrinking /nix/store/nppkg7zibkkfdsccavaxljl7x1svxvhj-nasm-2.13.03/bin/ndisasm
shrinking /nix/store/nppkg7zibkkfdsccavaxljl7x1svxvhj-nasm-2.13.03/bin/nasm
gzipping man pages under /nix/store/nppkg7zibkkfdsccavaxljl7x1svxvhj-nasm-2.13.03/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nppkg7zibkkfdsccavaxljl7x1svxvhj-nasm-2.13.03/bin 
patching script interpreter paths in /nix/store/nppkg7zibkkfdsccavaxljl7x1svxvhj-nasm-2.13.03
checking for references to /tmp/nix-build-nasm-2.13.03.drv-0 in /nix/store/nppkg7zibkkfdsccavaxljl7x1svxvhj-nasm-2.13.03...
/nix/store/nppkg7zibkkfdsccavaxljl7x1svxvhj-nasm-2.13.03
```
