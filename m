From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Source for NDI SDK as packaged not available anymore
Date: Fri, 28 Feb 2020 22:38:27 +0000
Message-ID: <81329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81329
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source for NDI SDK as packaged is not available anymore. Newtek does not make available old versions of their SDK and the version now served at http://new.tk/NDISDKLINUX does not match the version that is packaged.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA ndi`
2. `wget -O InstallNDISDK_v4_Linux.tar.gz http://new.tk/NDISDKLINUX`
3. `nix-prefetch-url file://$PWD/InstallNDISDK_v4_Linux.tar.gz`
4. `nix-env -iA ndi`

**Expected behavior**
NDI gets installed.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81329
