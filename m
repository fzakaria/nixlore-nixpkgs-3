From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.10.4 -> 1.11
Date: Sun, 04 Nov 2018 04:58:49 +0000
Message-ID: <49727.c435642399@nixpkgs.nixlore.dev>
In-Reply-To: <49727@nixpkgs.nixlore.dev>
References: <49727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49727#issuecomment-435642399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49727&attempt_id=6fcb16ab-4549-4fd7-9ad6-d203c1179a0c)

Attempted: jdupes

Partial log (click to expand)
```
install  -m 0644                jdupes.1 /nix/store/2f05485v8m1b8an3vdhpcvkxzil1v3p3-jdupes-1.11/share/man/man1/jdupes.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2f05485v8m1b8an3vdhpcvkxzil1v3p3-jdupes-1.11
shrinking /nix/store/2f05485v8m1b8an3vdhpcvkxzil1v3p3-jdupes-1.11/bin/jdupes
gzipping man pages under /nix/store/2f05485v8m1b8an3vdhpcvkxzil1v3p3-jdupes-1.11/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2f05485v8m1b8an3vdhpcvkxzil1v3p3-jdupes-1.11/bin
patching script interpreter paths in /nix/store/2f05485v8m1b8an3vdhpcvkxzil1v3p3-jdupes-1.11
checking for references to /build in /nix/store/2f05485v8m1b8an3vdhpcvkxzil1v3p3-jdupes-1.11...
/nix/store/2f05485v8m1b8an3vdhpcvkxzil1v3p3-jdupes-1.11
```
