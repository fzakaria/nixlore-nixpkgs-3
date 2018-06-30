From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qsyncthingtray fail to build
Date: Sat, 30 Jun 2018 03:35:55 +0000
Message-ID: <42802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42802
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`qsyncthingtray` failed to build when I did a `nixos-rebuild switch --upgrade`

```
CMake Error at CMakeLists.txt:131 (qt5_use_modules):
  Unknown CMake command "qt5_use_modules".


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qsyncthingtray-0.5.8.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/1fywy7y216zjv7vkv9a7hc4rj8865bcp-qsyncthingtray-0.5.8.drv' failed with exit code 1
```

Possibly related to #42352 and #42351

### Steps to reproduce
Install or upgrade `qsyncthingtray`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.11, NixOS, 18.09pre140958.696c6bed4e8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre144567.e686bd27719"`
 - channels(bill): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42802
