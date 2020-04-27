From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.03 Installer: Manual opens in Editor
Date: Mon, 27 Apr 2020 03:53:01 +0000
Message-ID: <86095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86095
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On the 20.03 graphical installer livesystem, the manual on desktop or "View NixOS documentation in a web browser" item from menu actually open the manual source code in Kate (editor)!

This is a horrible first impression of NixOS and many people will probably newer try it again. So fix this ASAP!

And add a test, so it will not happen again after that.

**To Reproduce**
Steps to reproduce the behavior:
1. download latest graphical iso
2. boot it
3. click manual on desktop

**Expected behavior**
manual opens in browser

**Screenshots**
![Screenshot from 2020-04-27 05-29-31](https://user-images.githubusercontent.com/91113/80331840-754a1180-8849-11ea-8e21-6c287f5498bc.png)

**Additional context**
I heard that experience from a friend and also read about it on twitter.

>#NixOS first impressions:
after you click on "NixOS Manual" on the desktop,
a nixos-manual-html/share/doc/nixos/index.html will open in a notepad.exe equivalent
>
>this is the most authentic linux experience i had since random update removed the luxury of have GUI on manjaro

https://twitter.com/dym_sh/status/1253813769114923008

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1577.74a80c5a9ab (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1577.74a80c5a9ab"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86095
