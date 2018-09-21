From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: install man page
Date: Fri, 21 Sep 2018 08:22:02 +0000
Message-ID: <47099.c423454514@nixpkgs.nixlore.dev>
In-Reply-To: <47099@nixpkgs.nixlore.dev>
References: <47099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47099#issuecomment-423454514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47099&attempt_id=f918ba5a-3927-4072-aaa9-76d9f559379d)

Attempted: bat

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lin646p50rnszc70lly88597rlsw6lkm-bat-0.7.0
shrinking /nix/store/lin646p50rnszc70lly88597rlsw6lkm-bat-0.7.0/bin/bat
gzipping man pages under /nix/store/lin646p50rnszc70lly88597rlsw6lkm-bat-0.7.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lin646p50rnszc70lly88597rlsw6lkm-bat-0.7.0/bin
patching script interpreter paths in /nix/store/lin646p50rnszc70lly88597rlsw6lkm-bat-0.7.0
checking for references to /build in /nix/store/lin646p50rnszc70lly88597rlsw6lkm-bat-0.7.0...
/nix/store/lin646p50rnszc70lly88597rlsw6lkm-bat-0.7.0
```
