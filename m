From: "BrunoChevalier" <BrunoChevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add share path to XDG_DATA_DIRS for citrix-receiver
Date: Thu, 29 Aug 2019 13:45:34 +0000
Message-ID: <67689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67689
X-GitHub-Login: BrunoChevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The installation path's share folder (f.e. /nix/store/lm0plpk26dxj3bqgis2r16gx5xqyy7s9-citrix-receiver-13.10.0/share/) should be added to XDG_DATA_DIRS.

**To Reproduce**
Steps to reproduce the behavior:
1. try to open an ica file with xdg-open
2. fail to find wfica.desktop
3. use the wrong program to open the ica file

**Expected behavior**
wfica.desktop should be able to be found by xdg-open

**Additional context**
google chrome uses xdg-open to open ica files.
I would like to be able to automatically start citrix receiver when clicking an ica link.


Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/remote/citrix-receiver
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67689
