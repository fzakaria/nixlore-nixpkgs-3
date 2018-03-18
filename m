From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mudlet package: Unknown module(s) in QT: uitools multimedia
Date: Sun, 18 Mar 2018 15:06:29 +0000
Message-ID: <37324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37324
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

while working on lua support, I tried updating mudlet but I have this issue (which also happens on master) @wyvie any idea ?
```
Info: creating stash file /build/Mudlet-Mudlet-3.0.0-delta/src/.qmake.stash
Project MESSAGE: mudlet will be installed to /nix/store/zn5k5aw6frf0x8bg66xcjaryjiqy2bkx-mudlet-3.0.0-delta/bin...
Project MESSAGE: Lua files will be installed to /nix/store/zn5k5aw6frf0x8bg66xcjaryjiqy2bkx-mudlet-3.0.0-delta/share/mudlet/lua...
Project MESSAGE: Geyser lua files will be installed to /nix/store/zn5k5aw6frf0x8bg66xcjaryjiqy2bkx-mudlet-3.0.0-delta/share/mudlet/lua/geyser...
Project ERROR: Unknown module(s) in QT: uitools multimedia
note: keeping build directory '/tmp/nix-build-mudlet-3.0.0-delta.drv-0'
```
### Steps to reproduce
`nix-build -A mudlet <master>`

## Technical details
sandboxed mode on 453a60ed9556f4cbbd1d3868419abd0a6c35992b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37324
