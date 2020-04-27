From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default NixOS wallpaper missing after update
Date: Mon, 27 Apr 2020 21:32:53 +0000
Message-ID: <86146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86146
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The default wallpaper was a NixOS flake. I actually like it and never changed it. Now i miss it.

![Screenshot from 2020-04-27 23-22-13](https://user-images.githubusercontent.com/91113/80422712-f56e8680-88de-11ea-8cab-cecb079147cd.png)

**To Reproduce**
Steps to reproduce the behavior:
1. use pantheon desktop
2. update to 20.03
3. login

**Expected behavior**
same default wallpaper as before instead of black screen

**Notify maintainers**
@worldofpeace 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1589.9137f05564e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(davidak): `""`
 - channels(root): `"nixos-20.03.1589.9137f05564e, nixos-hardware, nixos-unstable-20.09pre222973.7c399a4ee08"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86146
