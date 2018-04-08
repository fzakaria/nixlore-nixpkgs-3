From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: 2.2.2 -> 2.2.3
Date: Sun, 08 Apr 2018 03:21:03 +0000
Message-ID: <38590.c379516646@nixpkgs.nixlore.dev>
In-Reply-To: <38590@nixpkgs.nixlore.dev>
References: <38590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38590#issuecomment-379516646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38590&attempt_id=90afc7cc-8fd4-4acf-b87a-1f6bfe55308e)

Attempted: cheat

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wnvpalxxf4dw9yy5mr7bjwc69l4k358d-cheat-2.2.3
gzipping man pages under /nix/store/wnvpalxxf4dw9yy5mr7bjwc69l4k358d-cheat-2.2.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wnvpalxxf4dw9yy5mr7bjwc69l4k358d-cheat-2.2.3/lib  /nix/store/wnvpalxxf4dw9yy5mr7bjwc69l4k358d-cheat-2.2.3/bin
patching script interpreter paths in /nix/store/wnvpalxxf4dw9yy5mr7bjwc69l4k358d-cheat-2.2.3
checking for references to /build in /nix/store/wnvpalxxf4dw9yy5mr7bjwc69l4k358d-cheat-2.2.3...
wrapping `/nix/store/wnvpalxxf4dw9yy5mr7bjwc69l4k358d-cheat-2.2.3/bin/cheat'...
/nix/store/wnvpalxxf4dw9yy5mr7bjwc69l4k358d-cheat-2.2.3
```
