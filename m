From: "mbode" <mbode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kindlegen: Cannot unpack on macOS
Date: Thu, 28 Dec 2017 18:41:15 +0000
Message-ID: <33145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33145
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
nix-env -iA nixpkgs.kindlegen

installing ‘kindlegen-2.9’
these derivations will be built:
  /nix/store/k3d5lz3sh174g32gpagmyigjhmcrrjmf-kindlegen-2.9.drv
building path(s) ‘/nix/store/hc7pi5h59bb36f51kx2h2g5q29br8m69-kindlegen-2.9’
unpacking sources
unpacking source archive /nix/store/50xpj502d880q3rrgpxlfw73kyy6idcx-KindleGen_Mac_i386_v2_9.zip
do not know how to unpack source archive /nix/store/50xpj502d880q3rrgpxlfw73kyy6idcx-KindleGen_Mac_i386_v2_9.zip
builder for ‘/nix/store/k3d5lz3sh174g32gpagmyigjhmcrrjmf-kindlegen-2.9.drv’ failed with exit code 1
error: build of ‘/nix/store/k3d5lz3sh174g32gpagmyigjhmcrrjmf-kindlegen-2.9.drv’ failed
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.3.0, macOS 10.13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(bodem): `""`
 - channels(root): `"nixpkgs-18.03pre120540.b8f7027360"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33145
