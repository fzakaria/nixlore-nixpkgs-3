From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastjet: Fix build w/clang5
Date: Fri, 02 Feb 2018 17:01:18 +0000
Message-ID: <34534.c362643393@nixpkgs.nixlore.dev>
In-Reply-To: <34534@nixpkgs.nixlore.dev>
References: <34534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34534#issuecomment-362643393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34534&attempt_id=none)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pwlvf7vwscsfp6ln2r3d41jll8f31m9q-sacrifice-1.0.0
shrinking /nix/store/pwlvf7vwscsfp6ln2r3d41jll8f31m9q-sacrifice-1.0.0/lib/SacrificePlugin.so.0.0.0
shrinking /nix/store/pwlvf7vwscsfp6ln2r3d41jll8f31m9q-sacrifice-1.0.0/bin/run-pythia
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwlvf7vwscsfp6ln2r3d41jll8f31m9q-sacrifice-1.0.0/lib  /nix/store/pwlvf7vwscsfp6ln2r3d41jll8f31m9q-sacrifice-1.0.0/bin
patching script interpreter paths in /nix/store/pwlvf7vwscsfp6ln2r3d41jll8f31m9q-sacrifice-1.0.0
checking for references to /build in /nix/store/pwlvf7vwscsfp6ln2r3d41jll8f31m9q-sacrifice-1.0.0...
/nix/store/p69rj1wkv8hi6m7qcd6calv923x31x6b-fastjet-3.3.0
/nix/store/w1v98dy0v3qfbjh6nn8c3qfxlxsqrsyq-pythia-8.219
/nix/store/pwlvf7vwscsfp6ln2r3d41jll8f31m9q-sacrifice-1.0.0
```
