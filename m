From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod don't recognizes local imports
Date: Sat, 18 Oct 2014 16:55:06 +0000
Message-ID: <4584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4584
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By local import I mean `import Foo` when I have a module named `Foo` in the file `Foo.hs` in the same folder. It correctly recognizes imports from libraries, however.

Here there is the ghc-debug info:

```
Version: all versions must be the same.
  ghc.el version v5.1.1.0
  ghc-mod: unknown command: `-g'
  ghc-modi version 5.1.1.0 compiled by GHC 7.8.3
  The Glorious Glasgow Haskell Compilation System, version 7.8.3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4584
