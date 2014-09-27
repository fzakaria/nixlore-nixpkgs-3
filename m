From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SourceGraph doesn't work
Date: Sat, 27 Sep 2014 19:08:43 +0000
Message-ID: <4297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4297
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package: haskellPackages.SourceGraph
Version: 14.10pre49475.74f6be0 (Caterpillar)

```
$ SourceGraph Example.hs
ERROR:SourceGraph requires the tools from http://graphviz.org to be installed.

$ SourceGraph -help
ERROR:SourceGraph requires the tools from http://graphviz.org to be installed.
```

Note that SourceGraph's [default.nix](https://github.com/NixOS/nixpkgs/blob/43fd39de43794fa2a5200313dff4ba833e02c20f/pkgs/development/tools/haskell/SourceGraph/default.nix) already includes `graphviz`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4297
