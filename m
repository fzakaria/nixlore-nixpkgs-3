From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: structured-haskell-mode doesn't compile with haskell-src-exts
Date: Wed, 21 Jan 2015 21:47:20 +0000
Message-ID: <5894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5894
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance of adding a workaround for that? See https://github.com/chrisdone/structured-haskell-mode/issues/90
The compile error is

```
src/Main.hs:172:21:
    Not in scope: data constructor ‘IHead’
    Perhaps you meant ‘DHead’ (imported from Language.Haskell.Exts.Annotated)

src/Main.hs:173:21:
    Not in scope: data constructor ‘IHead’
    Perhaps you meant ‘DHead’ (imported from Language.Haskell.Exts.Annotated)
```

Edit:
This seems to be a haskellngPackages only problem, I guess the stable one does still use haskell-src-exts 0.15

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5894
