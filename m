From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyncall: install cmake modules, man pages, use upstream's preferred URL
Date: Wed, 16 May 2018 21:23:01 +0000
Message-ID: <40615.c389670206@nixpkgs.nixlore.dev>
In-Reply-To: <40615@nixpkgs.nixlore.dev>
References: <40615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40615#issuecomment-389670206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40615&attempt_id=cf4e8ec1-4817-4f21-93bf-82ab0c3cb5e4)

Attempted: dyncall

Partial log (click to expand)
```
cp /build/dyncall-1.0/./dynload/dynload.h  /nix/store/w8fpavm1c37fa28bqpl7wwgm0jra9ha2-dyncall-1.0/include
make[1]: Leaving directory '/build/dyncall-1.0/dynload'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w8fpavm1c37fa28bqpl7wwgm0jra9ha2-dyncall-1.0
gzipping man pages under /nix/store/w8fpavm1c37fa28bqpl7wwgm0jra9ha2-dyncall-1.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w8fpavm1c37fa28bqpl7wwgm0jra9ha2-dyncall-1.0/lib
patching script interpreter paths in /nix/store/w8fpavm1c37fa28bqpl7wwgm0jra9ha2-dyncall-1.0
checking for references to /build in /nix/store/w8fpavm1c37fa28bqpl7wwgm0jra9ha2-dyncall-1.0...
/nix/store/w8fpavm1c37fa28bqpl7wwgm0jra9ha2-dyncall-1.0
```
