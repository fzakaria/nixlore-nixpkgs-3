From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmspack: 0.6alpha -> 0.7.1alpha
Date: Wed, 15 Aug 2018 23:18:05 +0000
Message-ID: <45093.c413369559@nixpkgs.nixlore.dev>
In-Reply-To: <45093@nixpkgs.nixlore.dev>
References: <45093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45093#issuecomment-413369559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45093&attempt_id=e0e3d24c-f21b-4f2d-9682-d3d01b5aac77)

Attempted: libmspack

Partial log (click to expand)
```
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/mkdir -p '/nix/store/55p4lx0402xyz9k6jm5k0v1khqcnv51h-libmspack-0.7.1alpha/include'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 mspack/mspack.h '/nix/store/55p4lx0402xyz9k6jm5k0v1khqcnv51h-libmspack-0.7.1alpha/include'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/mkdir -p '/nix/store/55p4lx0402xyz9k6jm5k0v1khqcnv51h-libmspack-0.7.1alpha/lib/pkgconfig'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 libmspack.pc '/nix/store/55p4lx0402xyz9k6jm5k0v1khqcnv51h-libmspack-0.7.1alpha/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-libmspack-0.7.1alpha.drv-0/libmspack-0.7.1alpha'
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/55p4lx0402xyz9k6jm5k0v1khqcnv51h-libmspack-0.7.1alpha/lib  /nix/store/55p4lx0402xyz9k6jm5k0v1khqcnv51h-libmspack-0.7.1alpha/bin
patching script interpreter paths in /nix/store/55p4lx0402xyz9k6jm5k0v1khqcnv51h-libmspack-0.7.1alpha
/nix/store/55p4lx0402xyz9k6jm5k0v1khqcnv51h-libmspack-0.7.1alpha
```
