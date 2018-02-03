From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgit: 2.6 -> 2.7
Date: Sat, 03 Feb 2018 09:38:47 +0000
Message-ID: <34536.c362793894@nixpkgs.nixlore.dev>
In-Reply-To: <34536@nixpkgs.nixlore.dev>
References: <34536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34536#issuecomment-362793894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34536&attempt_id=7a065d74-01cf-4408-ab45-43ff4f88a780)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yv92swc2h5aivv1fi0vwfn4j4pdb8gdi-qgit-2.7
shrinking /nix/store/yv92swc2h5aivv1fi0vwfn4j4pdb8gdi-qgit-2.7/bin/qgit
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yv92swc2h5aivv1fi0vwfn4j4pdb8gdi-qgit-2.7/bin 
patching script interpreter paths in /nix/store/yv92swc2h5aivv1fi0vwfn4j4pdb8gdi-qgit-2.7
checking for references to /tmp/nix-build-qgit-2.7.drv-0 in /nix/store/yv92swc2h5aivv1fi0vwfn4j4pdb8gdi-qgit-2.7...
postPatchMkspecs
/nix/store/yv92swc2h5aivv1fi0vwfn4j4pdb8gdi-qgit-2.7
```
