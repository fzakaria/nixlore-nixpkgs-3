From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hnix: Fix build
Date: Fri, 27 Jul 2018 21:15:23 +0000
Message-ID: <44162.c408540685@nixpkgs.nixlore.dev>
In-Reply-To: <44162@nixpkgs.nixlore.dev>
References: <44162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44162#issuecomment-408540685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44162&attempt_id=ca4eb0a5-b107-41b4-9b3d-8b94c0282e2d)

Attempted: haskellPackages.hnix

Partial log (click to expand)
```
/nix/store/y06mk1hjnpy13g3ya775g6ylqb8g949c-hnix-0.5.2/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/libHShnix-0.5.2-GRObQNgD4K53WKtuuoSKVH-ghc8.4.3.dylib: fixing dylib
/nix/store/y06mk1hjnpy13g3ya775g6ylqb8g949c-hnix-0.5.2/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/libHShnix-0.5.2-GRObQNgD4K53WKtuuoSKVH-ghc8.4.3.dylib: fixing dylib
/nix/store/y06mk1hjnpy13g3ya775g6ylqb8g949c-hnix-0.5.2/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/libHShnix-0.5.2-GRObQNgD4K53WKtuuoSKVH-ghc8.4.3.dylib: fixing dylib
/nix/store/y06mk1hjnpy13g3ya775g6ylqb8g949c-hnix-0.5.2/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/libHShnix-0.5.2-GRObQNgD4K53WKtuuoSKVH-ghc8.4.3.dylib: fixing dylib
/nix/store/y06mk1hjnpy13g3ya775g6ylqb8g949c-hnix-0.5.2/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/libHShnix-0.5.2-GRObQNgD4K53WKtuuoSKVH-ghc8.4.3.dylib: fixing dylib
/nix/store/y06mk1hjnpy13g3ya775g6ylqb8g949c-hnix-0.5.2/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/libHShnix-0.5.2-GRObQNgD4K53WKtuuoSKVH-ghc8.4.3.dylib: fixing dylib
/nix/store/y06mk1hjnpy13g3ya775g6ylqb8g949c-hnix-0.5.2/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/libHShnix-0.5.2-GRObQNgD4K53WKtuuoSKVH-ghc8.4.3.dylib: fixing dylib
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0jp95ab7ssd96af9nbl7gsnrmapcbqn9-hnix-0.5.2-doc
/nix/store/y06mk1hjnpy13g3ya775g6ylqb8g949c-hnix-0.5.2
```
