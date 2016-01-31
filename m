From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc801: cabal doesn't build
Date: Sun, 31 Jan 2016 17:12:09 +0000
Message-ID: <12726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12726
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[13 of 79] Compiling Distribution.Version ( Distribution/Version.hs, /tmp/nix-build-Cabal-1.22.4.0.drv-0/Distribution/Version.o )

Distribution/Version.hs:116:10: error:
    Duplicate instance declarations:
      instance Binary Version
        -- Defined at Distribution/Version.hs:116:10
      instance [safe] Binary Version
        -- Defined in ‘binary-0.8.0.0:Data.Binary.Class’
builder for ‘/nix/store/12bx5pgabflzr50595i17aizyh6iqc85-Cabal-1.22.4.0.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12726
