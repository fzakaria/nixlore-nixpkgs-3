From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Mon, 09 Apr 2018 20:07:16 +0000
Message-ID: <38642.c379877532@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-379877532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38642&attempt_id=a4c0eb4c-6910-451d-b6e3-ececbf950daa)

Attempted: guake

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/j3flks546zarpscgmz8v9pld29kxils9-guake-3.0.5/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/j3flks546zarpscgmz8v9pld29kxils9-guake-3.0.5
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j3flks546zarpscgmz8v9pld29kxils9-guake-3.0.5/lib  /nix/store/j3flks546zarpscgmz8v9pld29kxils9-guake-3.0.5/bin
patching script interpreter paths in /nix/store/j3flks546zarpscgmz8v9pld29kxils9-guake-3.0.5
checking for references to /build in /nix/store/j3flks546zarpscgmz8v9pld29kxils9-guake-3.0.5...
wrapping `/nix/store/j3flks546zarpscgmz8v9pld29kxils9-guake-3.0.5/bin/.guake-wrapped'...
/nix/store/j3flks546zarpscgmz8v9pld29kxils9-guake-3.0.5
```
