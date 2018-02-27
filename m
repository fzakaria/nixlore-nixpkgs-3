From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cpp: 1.1.1 -> 1.1.3
Date: Tue, 27 Feb 2018 06:30:10 +0000
Message-ID: <35827.c368761952@nixpkgs.nixlore.dev>
In-Reply-To: <35827@nixpkgs.nixlore.dev>
References: <35827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35827#issuecomment-368761952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35827&attempt_id=d244c499-b1ee-4b77-816c-fbb745e1ddee)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/log4cpp'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bqnbjjvylbkm2gx6niln8z7jjk8zr69f-log4cpp-1.1.3
shrinking /nix/store/bqnbjjvylbkm2gx6niln8z7jjk8zr69f-log4cpp-1.1.3/lib/liblog4cpp.so.5.0.6
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bqnbjjvylbkm2gx6niln8z7jjk8zr69f-log4cpp-1.1.3/lib  /nix/store/bqnbjjvylbkm2gx6niln8z7jjk8zr69f-log4cpp-1.1.3/bin
patching script interpreter paths in /nix/store/bqnbjjvylbkm2gx6niln8z7jjk8zr69f-log4cpp-1.1.3
/nix/store/bqnbjjvylbkm2gx6niln8z7jjk8zr69f-log4cpp-1.1.3/bin/log4cpp-config: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/bqnbjjvylbkm2gx6niln8z7jjk8zr69f-log4cpp-1.1.3...
/nix/store/bqnbjjvylbkm2gx6niln8z7jjk8zr69f-log4cpp-1.1.3
```
