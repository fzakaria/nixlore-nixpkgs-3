From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtester: fix cross build
Date: Fri, 02 Mar 2018 11:22:13 +0000
Message-ID: <36207.c369895915@nixpkgs.nixlore.dev>
In-Reply-To: <36207@nixpkgs.nixlore.dev>
References: <36207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36207#issuecomment-369895915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36207&attempt_id=c999cdde-4859-4776-ad65-9f7e97a1462d)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/ga67pifij7np7p02aka6lp6v4ydqs9ky-memtester-4.3.0/man to /nix/store/ga67pifij7np7p02aka6lp6v4ydqs9ky-memtester-4.3.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/ga67pifij7np7p02aka6lp6v4ydqs9ky-memtester-4.3.0
shrinking /nix/store/ga67pifij7np7p02aka6lp6v4ydqs9ky-memtester-4.3.0/bin/memtester
gzipping man pages under /nix/store/ga67pifij7np7p02aka6lp6v4ydqs9ky-memtester-4.3.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ga67pifij7np7p02aka6lp6v4ydqs9ky-memtester-4.3.0/bin
patching script interpreter paths in /nix/store/ga67pifij7np7p02aka6lp6v4ydqs9ky-memtester-4.3.0
checking for references to /build in /nix/store/ga67pifij7np7p02aka6lp6v4ydqs9ky-memtester-4.3.0...
/nix/store/ga67pifij7np7p02aka6lp6v4ydqs9ky-memtester-4.3.0
```
