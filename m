From: "digitalsignalperson" <digitalsignalperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Creation date not shown in Dolphin file manager
Date: Mon, 09 Sep 2019 02:58:59 +0000
Message-ID: <68334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68334
X-GitHub-Login: digitalsignalperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In Dolphin, adding a column for "Created" date does not show anything in the column.

This is supposed to be fixed as of KDE Frameworks 5.58: 

> With KDE Frameworks 5.58, the Dolphin file manager and other KDE applications will finally begin displaying file creation dates/times as a long sought after feature on Linux systems. 
(https://www.phoronix.com/scan.php?page=news_item&px=KDE-Finally-File-Creation-Times)

KInfoCenter indicates KDE Frameworks Version 5.61.0. 

**To Reproduce**
Steps to reproduce the behavior:
1. Use nixos-unstable channel
2. Enable plasma5 desktop and sddm

**Expected behavior**
Creation date should be shown. Can confirm it works as expected on an Arch Linux install since 5.58

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.09pre191617.4e60699fa72 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre191617.4e60699fa72"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ plasma5 dolphin kdeFrameworks ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68334
