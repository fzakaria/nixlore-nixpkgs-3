From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.29.0 -> 1.29.1
Date: Wed, 03 Oct 2018 15:50:46 +0000
Message-ID: <47649.c426689381@nixpkgs.nixlore.dev>
In-Reply-To: <47649@nixpkgs.nixlore.dev>
References: <47649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47649#issuecomment-426689381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47649&attempt_id=be3aa933-d890-4851-b346-55bb3ee66c2b)

Attempted: rustc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b136lnmbssxq0qbwxcznr7a63vyssqyd-rustc-1.29.1-man
gzipping man pages under /nix/store/b136lnmbssxq0qbwxcznr7a63vyssqyd-rustc-1.29.1-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b136lnmbssxq0qbwxcznr7a63vyssqyd-rustc-1.29.1-man
checking for references to /build in /nix/store/b136lnmbssxq0qbwxcznr7a63vyssqyd-rustc-1.29.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/dbbbfxc7vhcnyhsjdjw1pxpf02hxfbaj-rustc-1.29.1-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dbbbfxc7vhcnyhsjdjw1pxpf02hxfbaj-rustc-1.29.1-doc
checking for references to /build in /nix/store/dbbbfxc7vhcnyhsjdjw1pxpf02hxfbaj-rustc-1.29.1-doc...
/nix/store/4nbhw0wz5fvxa2xszyb4x20wdq0qgpk6-rustc-1.29.1
```
