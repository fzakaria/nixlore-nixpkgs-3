From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs package recipes given wrong names
Date: Sat, 21 Jul 2018 14:20:44 +0000
Message-ID: <43893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43893
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

@periklis reports in #43609:

With the latest update i get the following error:
```
builder for '/nix/store/ail1ns5x2rbmp7nd2xjpg0b005j8m3rr-emacs-term-plus-20170508.1717.drv' failed with exit code 255; last 8 log lines:
  unpacking sources
  unpacking source archive /nix/store/jnwha91gkpdpf917k8y0im8jc27hsfmk-source
  source root is source
  patching sources
  configuring
  no configure script, doing nothing
  building
  Recipe 'term-plus' contains mismatched package name 'term+'
cannot build derivation '/nix/store/r9w1xk01bp5mz1risxdaq9y8qwpvsblm-emacs-with-packages-26.1.drv': 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43893
