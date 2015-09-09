From: "chamini2" <chamini2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dyld not working with cabal
Date: Wed, 09 Sep 2015 23:42:00 +0000
Message-ID: <9763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9763
X-GitHub-Login: chamini2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `cabal install`, it won't install dependencies and fail with:

```
Failed to install mtl-2.2.1
Build log ( /Users/matteo/Projects/angler/angler-lang/.cabal-sandbox/logs/mtl-2.2.1.log ):
dyld: Library not loaded: /nix/store/hnvcaq6mbr7lkscl6b27nmq332lr9m1m-gmp-5.1.3/lib/libgmp.10.dylib
  Referenced from: /Users/matteo/.cabal/setup-exe-cache/setup-Simple-Cabal-1.22.4.0-x86_64-osx-ghc-7.10.2
  Reason: image not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9763
