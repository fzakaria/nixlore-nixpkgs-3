From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc: Segmentation fault
Date: Mon, 25 May 2020 19:51:03 +0000
Message-ID: <88893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88893
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
program crash when clicking button

https://gist.github.com/davidak/399bf0129ecaa1d6da422bbb3be2f17b

**To Reproduce**
Steps to reproduce the behavior:
1. open a database in keepassxc
2. click settings, secret service integration
3. enable freedesktop integration
1. click edit database settings

**Expected behavior**
dialog open or something, no crash

**Screenshots**
![Screenshot from 2020-05-25 21 45 54](https://user-images.githubusercontent.com/91113/82839949-4f0fa400-9ed1-11ea-8e5a-9395149abc92.png)

**Notify maintainers**
@jonafato @turion

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"home-manager-20.03, nixos-20.03.1950.48723f48ab9, nixos-hardware, nixos-unstable-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: keepassxc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88893
