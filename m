From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: 0.11.0 -> 0.12.0
Date: Sun, 08 Apr 2018 05:09:31 +0000
Message-ID: <38598.c379520967@nixpkgs.nixlore.dev>
In-Reply-To: <38598@nixpkgs.nixlore.dev>
References: <38598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38598#issuecomment-379520967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38598&attempt_id=b369e1f6-0835-4432-849e-5a846a5c414f)

Attempted: check

Partial log (click to expand)
```
make[1]: Leaving directory '/build/check-0.12.0/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/884zd0n1kqjfm8gkk2ql8rzwshr6ldhl-check-0.12.0
shrinking /nix/store/884zd0n1kqjfm8gkk2ql8rzwshr6ldhl-check-0.12.0/lib/libcheck.so.0.0.0
gzipping man pages under /nix/store/884zd0n1kqjfm8gkk2ql8rzwshr6ldhl-check-0.12.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/884zd0n1kqjfm8gkk2ql8rzwshr6ldhl-check-0.12.0/lib  /nix/store/884zd0n1kqjfm8gkk2ql8rzwshr6ldhl-check-0.12.0/bin
patching script interpreter paths in /nix/store/884zd0n1kqjfm8gkk2ql8rzwshr6ldhl-check-0.12.0
checking for references to /build in /nix/store/884zd0n1kqjfm8gkk2ql8rzwshr6ldhl-check-0.12.0...
/nix/store/884zd0n1kqjfm8gkk2ql8rzwshr6ldhl-check-0.12.0
```
