From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.haskell-ng.packages.ghc784.gtk3 fails to build with missing pkg-config package
Date: Fri, 06 Feb 2015 03:48:53 +0000
Message-ID: <6190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6190
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to install the haskell gtk3 bindings from the haskell-ng packageset results in

```
setup: The pkg-config package gtk+-3.0 is required but it could not be found.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6190
