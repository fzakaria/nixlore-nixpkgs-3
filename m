From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sat, 13 Oct 2018 23:14:20 +0000
Message-ID: <48341.c429582926@nixpkgs.nixlore.dev>
In-Reply-To: <48341@nixpkgs.nixlore.dev>
References: <48341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48341#issuecomment-429582926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48341&attempt_id=e7dcc0b9-84b1-49a4-bd11-7c7101f907ae)

Attempted: zstd

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-zstd-1.3.6.drv-0/source/programs'
post-installation fixup
gzipping man pages under /nix/store/5mkd4g8mmyf5yh15vzf7kvv4q1fzm7wg-zstd-1.3.6/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5mkd4g8mmyf5yh15vzf7kvv4q1fzm7wg-zstd-1.3.6/lib  /nix/store/5mkd4g8mmyf5yh15vzf7kvv4q1fzm7wg-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/5mkd4g8mmyf5yh15vzf7kvv4q1fzm7wg-zstd-1.3.6
/nix/store/5mkd4g8mmyf5yh15vzf7kvv4q1fzm7wg-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/5mkd4g8mmyf5yh15vzf7kvv4q1fzm7wg-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/5mkd4g8mmyf5yh15vzf7kvv4q1fzm7wg-zstd-1.3.6/lib/libzstd.1.3.6.dylib: fixing dylib
/nix/store/5mkd4g8mmyf5yh15vzf7kvv4q1fzm7wg-zstd-1.3.6
```
