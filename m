From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvdstyler: 3.0.3 -> 3.0.4
Date: Mon, 26 Feb 2018 08:48:32 +0000
Message-ID: <35623.c368429219@nixpkgs.nixlore.dev>
In-Reply-To: <35623@nixpkgs.nixlore.dev>
References: <35623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35623#issuecomment-368429219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35623&attempt_id=a9dee48e-4251-45ea-8081-2ce4592c3e16)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xnqqq220xx6y59mi3ii7vj7rwqrx54i7-dvdstyler-3.0.4
shrinking /nix/store/xnqqq220xx6y59mi3ii7vj7rwqrx54i7-dvdstyler-3.0.4/bin/.dvdstyler-wrapped
gzipping man pages under /nix/store/xnqqq220xx6y59mi3ii7vj7rwqrx54i7-dvdstyler-3.0.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xnqqq220xx6y59mi3ii7vj7rwqrx54i7-dvdstyler-3.0.4/bin
patching script interpreter paths in /nix/store/xnqqq220xx6y59mi3ii7vj7rwqrx54i7-dvdstyler-3.0.4
checking for references to /build in /nix/store/xnqqq220xx6y59mi3ii7vj7rwqrx54i7-dvdstyler-3.0.4...
/nix/store/xnqqq220xx6y59mi3ii7vj7rwqrx54i7-dvdstyler-3.0.4
```
