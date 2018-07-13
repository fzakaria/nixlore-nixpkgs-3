From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscope: init at 1.4.1
Date: Fri, 13 Jul 2018 01:04:04 +0000
Message-ID: <43438.c404694960@nixpkgs.nixlore.dev>
In-Reply-To: <43438@nixpkgs.nixlore.dev>
References: <43438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43438#issuecomment-404694960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43438&attempt_id=82643425-fd41-41b0-8e42-f44157734a12)

Attempted: pkgsMusl.xscope

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xscope-1.4.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bbsnrj9v13jmb0g5wm00mz3h4liv5310-xscope-1.4.1
shrinking /nix/store/bbsnrj9v13jmb0g5wm00mz3h4liv5310-xscope-1.4.1/bin/xscope
gzipping man pages under /nix/store/bbsnrj9v13jmb0g5wm00mz3h4liv5310-xscope-1.4.1/share/man/
strip is /nix/store/5ihkpxfwb2s4k92pdl82pg9k7dbr99k6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bbsnrj9v13jmb0g5wm00mz3h4liv5310-xscope-1.4.1/bin
patching script interpreter paths in /nix/store/bbsnrj9v13jmb0g5wm00mz3h4liv5310-xscope-1.4.1
checking for references to /build in /nix/store/bbsnrj9v13jmb0g5wm00mz3h4liv5310-xscope-1.4.1...
/nix/store/bbsnrj9v13jmb0g5wm00mz3h4liv5310-xscope-1.4.1
```
