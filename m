From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlog: init at 2.0.15
Date: Thu, 19 Jul 2018 06:19:29 +0000
Message-ID: <43606.c406167076@nixpkgs.nixlore.dev>
In-Reply-To: <43606@nixpkgs.nixlore.dev>
References: <43606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43606#issuecomment-406167076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43606&attempt_id=19ecc7d1-106d-4b7d-8c17-0031b43c63e5)

Attempted: xlog

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jzp12rm38xqjqvjhrkiwlnzj5cx587dp-xlog-2.0.15
shrinking /nix/store/jzp12rm38xqjqvjhrkiwlnzj5cx587dp-xlog-2.0.15/bin/xlog
gzipping man pages under /nix/store/jzp12rm38xqjqvjhrkiwlnzj5cx587dp-xlog-2.0.15/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jzp12rm38xqjqvjhrkiwlnzj5cx587dp-xlog-2.0.15/bin
patching script interpreter paths in /nix/store/jzp12rm38xqjqvjhrkiwlnzj5cx587dp-xlog-2.0.15
checking for references to /build in /nix/store/jzp12rm38xqjqvjhrkiwlnzj5cx587dp-xlog-2.0.15...
```
