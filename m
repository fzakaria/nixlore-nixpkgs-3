From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.1 -> 1.4
Date: Tue, 23 Oct 2018 09:58:06 +0000
Message-ID: <48570.c432181425@nixpkgs.nixlore.dev>
In-Reply-To: <48570@nixpkgs.nixlore.dev>
References: <48570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48570#issuecomment-432181425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48570&attempt_id=9ab92ded-df0e-4ea5-9d97-11fd5fd8bdff)

Attempted: buildah

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/is3w14sbi86v9gisz5hxhryj6f96l3q7-buildah-1.4-bin/bin
patching script interpreter paths in /nix/store/is3w14sbi86v9gisz5hxhryj6f96l3q7-buildah-1.4-bin
checking for references to /build in /nix/store/is3w14sbi86v9gisz5hxhryj6f96l3q7-buildah-1.4-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/d8wsccxjpjn63if2jd9zc3l7rwq47a22-buildah-1.4-man
gzipping man pages under /nix/store/d8wsccxjpjn63if2jd9zc3l7rwq47a22-buildah-1.4-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d8wsccxjpjn63if2jd9zc3l7rwq47a22-buildah-1.4-man
checking for references to /build in /nix/store/d8wsccxjpjn63if2jd9zc3l7rwq47a22-buildah-1.4-man...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
