From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: Ghc 8.4.4 default 18.09
Date: Wed, 28 Nov 2018 07:18:46 +0000
Message-ID: <51156.c442344865@nixpkgs.nixlore.dev>
In-Reply-To: <51156@nixpkgs.nixlore.dev>
References: <51156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51156#issuecomment-442344865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51156&attempt_id=951e3951-dbd3-4853-9c43-446d137c62f5)

Attempted: haskellPackages.hnix

Partial log (click to expand)
```
/nix/store/p64x58ab375g9gymv8fw1vm8a1xy6hmg-hnix-0.5.2/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHShnix-0.5.2-64MPb9SQ9btHKJyhN5cCCB-ghc8.4.4.dylib: fixing dylib
/nix/store/p64x58ab375g9gymv8fw1vm8a1xy6hmg-hnix-0.5.2/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHShnix-0.5.2-64MPb9SQ9btHKJyhN5cCCB-ghc8.4.4.dylib: fixing dylib
/nix/store/p64x58ab375g9gymv8fw1vm8a1xy6hmg-hnix-0.5.2/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHShnix-0.5.2-64MPb9SQ9btHKJyhN5cCCB-ghc8.4.4.dylib: fixing dylib
/nix/store/p64x58ab375g9gymv8fw1vm8a1xy6hmg-hnix-0.5.2/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHShnix-0.5.2-64MPb9SQ9btHKJyhN5cCCB-ghc8.4.4.dylib: fixing dylib
/nix/store/p64x58ab375g9gymv8fw1vm8a1xy6hmg-hnix-0.5.2/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHShnix-0.5.2-64MPb9SQ9btHKJyhN5cCCB-ghc8.4.4.dylib: fixing dylib
/nix/store/p64x58ab375g9gymv8fw1vm8a1xy6hmg-hnix-0.5.2/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHShnix-0.5.2-64MPb9SQ9btHKJyhN5cCCB-ghc8.4.4.dylib: fixing dylib
/nix/store/p64x58ab375g9gymv8fw1vm8a1xy6hmg-hnix-0.5.2/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/libHShnix-0.5.2-64MPb9SQ9btHKJyhN5cCCB-ghc8.4.4.dylib: fixing dylib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ya2qsf1x02sbkrrfhc2sbn4swaqs6k7y-hnix-0.5.2-doc
/nix/store/p64x58ab375g9gymv8fw1vm8a1xy6hmg-hnix-0.5.2
```
