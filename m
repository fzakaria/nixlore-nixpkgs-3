From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.Nuitka: 0.6.0.4 -> 0.6.0.6
Date: Sun, 18 Nov 2018 22:26:37 +0000
Message-ID: <50633.c439731587@nixpkgs.nixlore.dev>
In-Reply-To: <50633@nixpkgs.nixlore.dev>
References: <50633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50633#issuecomment-439731587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50633&attempt_id=f532abff-4140-428d-8c39-c51bca8f7bd5)

Attempted: python36Packages.Nuitka

Partial log (click to expand)
```
Successfully installed Nuitka-0.6.0.6
/build/Nuitka-0.6.0.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n17d2kb3c9584xnwddiz0v46gwnr49jy-python3.6-Nuitka-0.6.0.6
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n17d2kb3c9584xnwddiz0v46gwnr49jy-python3.6-Nuitka-0.6.0.6/lib  /nix/store/n17d2kb3c9584xnwddiz0v46gwnr49jy-python3.6-Nuitka-0.6.0.6/bin
patching script interpreter paths in /nix/store/n17d2kb3c9584xnwddiz0v46gwnr49jy-python3.6-Nuitka-0.6.0.6
checking for references to /build in /nix/store/n17d2kb3c9584xnwddiz0v46gwnr49jy-python3.6-Nuitka-0.6.0.6...
wrapping `/nix/store/n17d2kb3c9584xnwddiz0v46gwnr49jy-python3.6-Nuitka-0.6.0.6/bin/nuitka3-run'...
wrapping `/nix/store/n17d2kb3c9584xnwddiz0v46gwnr49jy-python3.6-Nuitka-0.6.0.6/bin/nuitka3'...
```
