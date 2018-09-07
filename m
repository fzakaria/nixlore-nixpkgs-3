From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update dead homepage links
Date: Fri, 07 Sep 2018 23:35:11 +0000
Message-ID: <46347.c419592653@nixpkgs.nixlore.dev>
In-Reply-To: <46347@nixpkgs.nixlore.dev>
References: <46347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46347#issuecomment-419592653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46347&attempt_id=90ddac7f-40e5-4218-b7ac-b46ac429a01e)

Attempted: x11_ssh_askpass

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/md7hw1cs0ryqcbyjqj73ky92y6w7gbcx-x11-ssh-askpass-1.2.4.1/libexec
patching script interpreter paths in /nix/store/md7hw1cs0ryqcbyjqj73ky92y6w7gbcx-x11-ssh-askpass-1.2.4.1
checking for references to /build in /nix/store/md7hw1cs0ryqcbyjqj73ky92y6w7gbcx-x11-ssh-askpass-1.2.4.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/m0pvin94xs9ikcj1lkywx720mxajr9n8-x11-ssh-askpass-1.2.4.1-man
gzipping man pages under /nix/store/m0pvin94xs9ikcj1lkywx720mxajr9n8-x11-ssh-askpass-1.2.4.1-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m0pvin94xs9ikcj1lkywx720mxajr9n8-x11-ssh-askpass-1.2.4.1-man
checking for references to /build in /nix/store/m0pvin94xs9ikcj1lkywx720mxajr9n8-x11-ssh-askpass-1.2.4.1-man...
/nix/store/md7hw1cs0ryqcbyjqj73ky92y6w7gbcx-x11-ssh-askpass-1.2.4.1
```
