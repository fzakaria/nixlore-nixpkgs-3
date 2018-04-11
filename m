From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Wed, 11 Apr 2018 18:29:06 +0000
Message-ID: <38642.c380551171@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-380551171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38642&attempt_id=a603e5c1-c3ce-43e9-bbcb-cc132cbaeb59)

Attempted: guake

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/wixng98ifr1nrpilimg392m3vfxx90mz-guake-unstable-2018-04-11/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/wixng98ifr1nrpilimg392m3vfxx90mz-guake-unstable-2018-04-11
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wixng98ifr1nrpilimg392m3vfxx90mz-guake-unstable-2018-04-11/lib  /nix/store/wixng98ifr1nrpilimg392m3vfxx90mz-guake-unstable-2018-04-11/bin
patching script interpreter paths in /nix/store/wixng98ifr1nrpilimg392m3vfxx90mz-guake-unstable-2018-04-11
checking for references to /tmp/nix-build-guake-unstable-2018-04-11.drv-0 in /nix/store/wixng98ifr1nrpilimg392m3vfxx90mz-guake-unstable-2018-04-11...
wrapping `/nix/store/wixng98ifr1nrpilimg392m3vfxx90mz-guake-unstable-2018-04-11/bin/.guake-wrapped'...
/nix/store/wixng98ifr1nrpilimg392m3vfxx90mz-guake-unstable-2018-04-11
```
