From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lximage-qt: 0.6.0 -> 0.7.0
Date: Wed, 04 Jul 2018 05:37:32 +0000
Message-ID: <42989.c402368610@nixpkgs.nixlore.dev>
In-Reply-To: <42989@nixpkgs.nixlore.dev>
References: <42989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42989#issuecomment-402368610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42989&attempt_id=bd0de028-c915-408e-bc46-f092ac4d42c9)

Attempted: lxqt.lximage-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m72cnrqjnypdjwhbl4zhv0nbgc93bcgp-lximage-qt-0.7.0
shrinking /nix/store/m72cnrqjnypdjwhbl4zhv0nbgc93bcgp-lximage-qt-0.7.0/bin/lximage-qt
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m72cnrqjnypdjwhbl4zhv0nbgc93bcgp-lximage-qt-0.7.0/bin
patching script interpreter paths in /nix/store/m72cnrqjnypdjwhbl4zhv0nbgc93bcgp-lximage-qt-0.7.0
checking for references to /build in /nix/store/m72cnrqjnypdjwhbl4zhv0nbgc93bcgp-lximage-qt-0.7.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/m72cnrqjnypdjwhbl4zhv0nbgc93bcgp-lximage-qt-0.7.0
```
