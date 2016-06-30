From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc 8.0.1 is actually ghc 8.0.0 in nixos-16.03
Date: Thu, 30 Jun 2016 19:25:10 +0000
Message-ID: <16629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16629
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix-shell -p haskell.compiler.ghc801 --run 'ghc --version'
The Glorious Glasgow Haskell Compilation System, version 8.0.0.20160204
```

This is a mistake, right?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16629
