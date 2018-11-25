From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.simplekml: Init at 1.3.1
Date: Sun, 25 Nov 2018 23:44:11 +0000
Message-ID: <50883.c441484769@nixpkgs.nixlore.dev>
In-Reply-To: <50883@nixpkgs.nixlore.dev>
References: <50883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50883#issuecomment-441484769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50883&attempt_id=6f1c4464-a033-45fd-9688-09515dc2d439)

Attempted: pythonPackages.simplekml, python3Packages.simplekml

Partial log (click to expand)
```
Successfully installed simplekml-1.3.1
/build/simplekml-1.3.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4s2a3i5d60grlkqsp2v1yisba0pbjwxv-python3.7-simplekml-1.3.1
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4s2a3i5d60grlkqsp2v1yisba0pbjwxv-python3.7-simplekml-1.3.1/lib
patching script interpreter paths in /nix/store/4s2a3i5d60grlkqsp2v1yisba0pbjwxv-python3.7-simplekml-1.3.1
checking for references to /build in /nix/store/4s2a3i5d60grlkqsp2v1yisba0pbjwxv-python3.7-simplekml-1.3.1...
/nix/store/3bdpzh8f8g4hla29ppi5adknxi90jx20-python2.7-simplekml-1.3.1
/nix/store/4s2a3i5d60grlkqsp2v1yisba0pbjwxv-python3.7-simplekml-1.3.1
```
