From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 7.1.0 -> 7.2.0
Date: Mon, 29 Oct 2018 13:28:02 +0000
Message-ID: <49391.c433909402@nixpkgs.nixlore.dev>
In-Reply-To: <49391@nixpkgs.nixlore.dev>
References: <49391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49391#issuecomment-433909402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49391&attempt_id=993035d0-3986-418f-b1be-a6feeee1f40c)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/wxd6wsppn13v2wmhvjn46z24x78w5f5p-fd-7.2.0/man to /nix/store/wxd6wsppn13v2wmhvjn46z24x78w5f5p-fd-7.2.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/wxd6wsppn13v2wmhvjn46z24x78w5f5p-fd-7.2.0
shrinking /nix/store/wxd6wsppn13v2wmhvjn46z24x78w5f5p-fd-7.2.0/bin/fd
gzipping man pages under /nix/store/wxd6wsppn13v2wmhvjn46z24x78w5f5p-fd-7.2.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxd6wsppn13v2wmhvjn46z24x78w5f5p-fd-7.2.0/bin
patching script interpreter paths in /nix/store/wxd6wsppn13v2wmhvjn46z24x78w5f5p-fd-7.2.0
checking for references to /build in /nix/store/wxd6wsppn13v2wmhvjn46z24x78w5f5p-fd-7.2.0...
/nix/store/wxd6wsppn13v2wmhvjn46z24x78w5f5p-fd-7.2.0
```
