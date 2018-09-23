From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxcb: 1.12 -> 1.13
Date: Sun, 23 Sep 2018 13:21:42 +0000
Message-ID: <47219.c423816113@nixpkgs.nixlore.dev>
In-Reply-To: <47219@nixpkgs.nixlore.dev>
References: <47219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47219#issuecomment-423816113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47219&attempt_id=4bf476bc-d226-41da-bcc8-bd3919fc0bb4)

Attempted: xorg.libxcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qhmammyv6wkvh8cs35m9vq35wik11nav-libxcb-1.13-man
gzipping man pages under /nix/store/qhmammyv6wkvh8cs35m9vq35wik11nav-libxcb-1.13-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qhmammyv6wkvh8cs35m9vq35wik11nav-libxcb-1.13-man
checking for references to /build in /nix/store/qhmammyv6wkvh8cs35m9vq35wik11nav-libxcb-1.13-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/a36kkjlnv2r51k7kyf6ysy7nxqb5i3v5-libxcb-1.13-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a36kkjlnv2r51k7kyf6ysy7nxqb5i3v5-libxcb-1.13-doc
checking for references to /build in /nix/store/a36kkjlnv2r51k7kyf6ysy7nxqb5i3v5-libxcb-1.13-doc...
/nix/store/qcyg5alsk0blzr0pjp3jaizljfkisppn-libxcb-1.13
```
