From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastjet: Fix build w/clang5
Date: Fri, 02 Feb 2018 17:02:11 +0000
Message-ID: <34534.c362643647@nixpkgs.nixlore.dev>
In-Reply-To: <34534@nixpkgs.nixlore.dev>
References: <34534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34534#issuecomment-362643647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34534&attempt_id=952c2813-40ed-4c05-93a0-31a07605476d)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1467ids2v0l41rib252bxv5xavirka89-sacrifice-1.0.0
shrinking /nix/store/1467ids2v0l41rib252bxv5xavirka89-sacrifice-1.0.0/bin/run-pythia
shrinking /nix/store/1467ids2v0l41rib252bxv5xavirka89-sacrifice-1.0.0/lib/SacrificePlugin.so.0.0.0
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1467ids2v0l41rib252bxv5xavirka89-sacrifice-1.0.0/lib  /nix/store/1467ids2v0l41rib252bxv5xavirka89-sacrifice-1.0.0/bin 
patching script interpreter paths in /nix/store/1467ids2v0l41rib252bxv5xavirka89-sacrifice-1.0.0
checking for references to /tmp/nix-build-sacrifice-1.0.0.drv-0 in /nix/store/1467ids2v0l41rib252bxv5xavirka89-sacrifice-1.0.0...
/nix/store/zrgni0hmjga4ka846q9kr6l80bvg16fp-fastjet-3.3.0
/nix/store/vnbdd46li1ymn6c3cmm7fnlg4bm2qwck-pythia-8.219
/nix/store/1467ids2v0l41rib252bxv5xavirka89-sacrifice-1.0.0
```
