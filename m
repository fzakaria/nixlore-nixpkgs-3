From: "superbobry" <superbobry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cutegram missing QtQuick
Date: Sat, 16 Jun 2018 11:16:55 +0000
Message-ID: <42096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42096
X-GitHub-Login: superbobry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I wonder if this is a packaging or a configuration issue?

```
QQmlComponent: Component is not ready
"file:///nix/store/yd466g5s8gn6ihjirxdwpw2akj8xqc3x-cutegram-2.7.1/share/cutegram/themes//Abrisham.qml:3 module \"QtQuick\" is not installed\n"
qrc:/qml/Cutegram/main.qml:5:1: module "QtGraphicalEffects" is not installed
qrc:/qml/Cutegram/main.qml:4:1: module "QtQuick.Controls" is not installed
qrc:/qml/Cutegram/main.qml:1:1: module "QtQuick" is not installed
qrc:/qml/Cutegram/main.qml:5:1: module "QtGraphicalEffects" is not installed
qrc:/qml/Cutegram/main.qml:4:1: module "QtQuick.Controls" is not installed
qrc:/qml/Cutegram/main.qml:1:1: module "QtQuick" is not installed
qrc:/qml/Cutegram/main.qml:5:1: module "QtGraphicalEffects" is not installed
qrc:/qml/Cutegram/main.qml:4:1: module "QtQuick.Controls" is not installed
qrc:/qml/Cutegram/main.qml:1:1: module "QtQuick" is not installed
```

### Steps to reproduce

```
nix-env -i cutegram && cutegram
``` 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.132646.08d245eb31a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(superbobry): `""`
 - channels(root): `"nixos-18.03.132646.08d245eb31a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42096
