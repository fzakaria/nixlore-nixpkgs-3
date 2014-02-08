From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ktouch starts with an empty window
Date: Sat, 08 Feb 2014 13:52:33 +0000
Message-ID: <1709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1709
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed ktouch via `nix-env -i ktouch` and started it via `ktouch`. I do not have a full KDE desktop. The error message is the following:

```
% ktouch                                               
ktouch(24956)/kdeui (KIconLoader): Error: standard icon theme "oxygen" not found! 

file:///nix/store/vxqczxl1qbm61a6da16msiw38ra95sc6-ktouch-4.10.5/share/apps/ktouch/qml/main.qml:114:5: Type HomeScreen unavailable 
         HomeScreen { 
         ^ 
file:///nix/store/vxqczxl1qbm61a6da16msiw38ra95sc6-ktouch-4.10.5/share/apps/ktouch/qml/HomeScreen.qml:19:1: module "org.kde.plasma.core" is not installed 
     import org.kde.plasma.core 0.1 as PlasmaCore 
     ^ 
```

I guess this should be easy to fix, but I am not familiar with the way ktouch is packaged.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1709
