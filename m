From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: integrate vscode with libdbusmenu
Date: Wed, 31 Jul 2019 17:46:05 +0000
Message-ID: <65680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65680
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Allow vscode and firefox support for libdbusmenu,like with libreoffice

**To Reproduce**
Steps to reproduce the behavior:
1. Install `vscode` in KDE
2. Run `code` with ` "window.titleBarStyle": "native"`

**Expected behavior**
The title bar integrated in KDE's menu button

**Screenshots**
![Desktop 2_001](https://user-images.githubusercontent.com/6931743/62236426-9a931780-b3be-11e9-95d2-7cfbceac6855.png)


**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.16, NixOS, 19.09pre186408.3d84cffe955 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre20190712_aa82f8b`
 - channels(root): `"nixos-19.09pre186408.3d84cffe955"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
- vscode
- vscode-with-extensions
- vscodium
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65680
