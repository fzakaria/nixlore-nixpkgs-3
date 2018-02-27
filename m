From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impressive: 0.11.1 -> 0.12.0
Date: Tue, 27 Feb 2018 03:22:27 +0000
Message-ID: <35716.c368734363@nixpkgs.nixlore.dev>
In-Reply-To: <35716@nixpkgs.nixlore.dev>
References: <35716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35716#issuecomment-368734363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35716&attempt_id=aba0bccc-7063-4836-b154-08ec062ff019)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1340axpp3glc0sm2c5nylypsqrqi2r4l-impressive-0.12.0
gzipping man pages under /nix/store/1340axpp3glc0sm2c5nylypsqrqi2r4l-impressive-0.12.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1340axpp3glc0sm2c5nylypsqrqi2r4l-impressive-0.12.0/bin
patching script interpreter paths in /nix/store/1340axpp3glc0sm2c5nylypsqrqi2r4l-impressive-0.12.0
/nix/store/1340axpp3glc0sm2c5nylypsqrqi2r4l-impressive-0.12.0/bin/.impressive-wrapped: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/5yb6nvp2jp8ddmqphfmysza1pc3m82rj-python-2.7.14-env/bin/python2"
checking for references to /build in /nix/store/1340axpp3glc0sm2c5nylypsqrqi2r4l-impressive-0.12.0...
/nix/store/1340axpp3glc0sm2c5nylypsqrqi2r4l-impressive-0.12.0
```
