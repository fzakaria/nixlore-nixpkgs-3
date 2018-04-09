From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Mon, 09 Apr 2018 22:05:10 +0000
Message-ID: <38642.c379908390@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-379908390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38642&attempt_id=7a7623bd-7e4f-4b5c-a0f3-8994b362c9df)

Attempted: guake

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/d540nm4kwhc6whz7b5iriqfwkiywg6hq-guake-3.0.5/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/d540nm4kwhc6whz7b5iriqfwkiywg6hq-guake-3.0.5
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d540nm4kwhc6whz7b5iriqfwkiywg6hq-guake-3.0.5/lib  /nix/store/d540nm4kwhc6whz7b5iriqfwkiywg6hq-guake-3.0.5/bin
patching script interpreter paths in /nix/store/d540nm4kwhc6whz7b5iriqfwkiywg6hq-guake-3.0.5
checking for references to /tmp/nix-build-guake-3.0.5.drv-0 in /nix/store/d540nm4kwhc6whz7b5iriqfwkiywg6hq-guake-3.0.5...
wrapping `/nix/store/d540nm4kwhc6whz7b5iriqfwkiywg6hq-guake-3.0.5/bin/.guake-wrapped'...
/nix/store/d540nm4kwhc6whz7b5iriqfwkiywg6hq-guake-3.0.5
```
