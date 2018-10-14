From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sun, 14 Oct 2018 13:53:16 +0000
Message-ID: <47965.c429628267@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429628267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=1c3f3858-77ba-4517-8d5c-616811455fee)

Attempted: zstd

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-zstd-1.3.6.drv-0/source/programs'
post-installation fixup
gzipping man pages under /nix/store/nc6qjnxic5ak40cyb8a3nzmd7njp96b7-zstd-1.3.6/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nc6qjnxic5ak40cyb8a3nzmd7njp96b7-zstd-1.3.6/lib  /nix/store/nc6qjnxic5ak40cyb8a3nzmd7njp96b7-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/nc6qjnxic5ak40cyb8a3nzmd7njp96b7-zstd-1.3.6
/nix/store/nc6qjnxic5ak40cyb8a3nzmd7njp96b7-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/nc6qjnxic5ak40cyb8a3nzmd7njp96b7-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/nc6qjnxic5ak40cyb8a3nzmd7njp96b7-zstd-1.3.6/lib/libzstd.1.3.6.dylib: fixing dylib
/nix/store/nc6qjnxic5ak40cyb8a3nzmd7njp96b7-zstd-1.3.6
```
