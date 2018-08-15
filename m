From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libmspack: 0.6alpha -> 0.7.1alpha
Date: Wed, 15 Aug 2018 23:18:42 +0000
Message-ID: <45094.c413369669@nixpkgs.nixlore.dev>
In-Reply-To: <45094@nixpkgs.nixlore.dev>
References: <45094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45094#issuecomment-413369669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45094&attempt_id=e37d1a67-4ef6-470a-9e6e-ac52f8323683)

Attempted: libmspack

Partial log (click to expand)
```
 /nix/store/pmgifckpynw763k45r0kf3fadjn8w9yy-coreutils-8.29/bin/mkdir -p '/nix/store/y7cpq3kywlwbakg8xccpb0r330g9i00q-libmspack-0.7.1alpha/include'
 /nix/store/pmgifckpynw763k45r0kf3fadjn8w9yy-coreutils-8.29/bin/install -c -m 644 mspack/mspack.h '/nix/store/y7cpq3kywlwbakg8xccpb0r330g9i00q-libmspack-0.7.1alpha/include'
 /nix/store/pmgifckpynw763k45r0kf3fadjn8w9yy-coreutils-8.29/bin/mkdir -p '/nix/store/y7cpq3kywlwbakg8xccpb0r330g9i00q-libmspack-0.7.1alpha/lib/pkgconfig'
 /nix/store/pmgifckpynw763k45r0kf3fadjn8w9yy-coreutils-8.29/bin/install -c -m 644 libmspack.pc '/nix/store/y7cpq3kywlwbakg8xccpb0r330g9i00q-libmspack-0.7.1alpha/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-libmspack-0.7.1alpha.drv-0/libmspack-0.7.1alpha'
post-installation fixup
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y7cpq3kywlwbakg8xccpb0r330g9i00q-libmspack-0.7.1alpha/lib  /nix/store/y7cpq3kywlwbakg8xccpb0r330g9i00q-libmspack-0.7.1alpha/bin
patching script interpreter paths in /nix/store/y7cpq3kywlwbakg8xccpb0r330g9i00q-libmspack-0.7.1alpha
/nix/store/y7cpq3kywlwbakg8xccpb0r330g9i00q-libmspack-0.7.1alpha
```
