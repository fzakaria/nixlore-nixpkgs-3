From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libLAS: build with LASzip support
Date: Sat, 21 Apr 2018 09:09:19 +0000
Message-ID: <39284.c383279869@nixpkgs.nixlore.dev>
In-Reply-To: <39284@nixpkgs.nixlore.dev>
References: <39284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39284#issuecomment-383279869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39284&attempt_id=957fca2f-acb5-48b7-9e6e-234d67c7e576)

Attempted: libLAS

Partial log (click to expand)
```
-- Installing: /nix/store/k59z3js3rgj1rbnkr02zg3x16ya3c88h-libLAS-1.8.1/share/cmake/libLAS/liblas-depends.cmake
-- Installing: /nix/store/k59z3js3rgj1rbnkr02zg3x16ya3c88h-libLAS-1.8.1/share/cmake/libLAS/liblas-depends-release.cmake
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k59z3js3rgj1rbnkr02zg3x16ya3c88h-libLAS-1.8.1/lib  /nix/store/k59z3js3rgj1rbnkr02zg3x16ya3c88h-libLAS-1.8.1/bin
patching script interpreter paths in /nix/store/k59z3js3rgj1rbnkr02zg3x16ya3c88h-libLAS-1.8.1
/nix/store/k59z3js3rgj1rbnkr02zg3x16ya3c88h-libLAS-1.8.1/bin/liblas-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/k59z3js3rgj1rbnkr02zg3x16ya3c88h-libLAS-1.8.1/lib/liblas_c.2.4.0.dylib: fixing dylib
/nix/store/k59z3js3rgj1rbnkr02zg3x16ya3c88h-libLAS-1.8.1/lib/liblas.2.4.0.dylib: fixing dylib
/nix/store/k59z3js3rgj1rbnkr02zg3x16ya3c88h-libLAS-1.8.1
```
