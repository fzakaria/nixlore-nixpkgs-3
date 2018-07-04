From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtv: 1.22.1 -> 1.23.0
Date: Wed, 04 Jul 2018 01:12:14 +0000
Message-ID: <42960.c402333927@nixpkgs.nixlore.dev>
In-Reply-To: <42960@nixpkgs.nixlore.dev>
References: <42960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42960#issuecomment-402333927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42960&attempt_id=e38c809c-d132-4401-bba0-8110aa21f7dd)

Attempted: rtv

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0g055jbypwh98q3k67bzzqqvng9sw05m-rtv-1.23.0
gzipping man pages under /nix/store/0g055jbypwh98q3k67bzzqqvng9sw05m-rtv-1.23.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0g055jbypwh98q3k67bzzqqvng9sw05m-rtv-1.23.0/lib  /nix/store/0g055jbypwh98q3k67bzzqqvng9sw05m-rtv-1.23.0/bin
patching script interpreter paths in /nix/store/0g055jbypwh98q3k67bzzqqvng9sw05m-rtv-1.23.0
checking for references to /build in /nix/store/0g055jbypwh98q3k67bzzqqvng9sw05m-rtv-1.23.0...
wrapping `/nix/store/0g055jbypwh98q3k67bzzqqvng9sw05m-rtv-1.23.0/bin/rtv'...
/nix/store/0g055jbypwh98q3k67bzzqqvng9sw05m-rtv-1.23.0
```
