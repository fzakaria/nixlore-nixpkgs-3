From: "Th0rgal" <Th0rgal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Php not working with nginx
Date: Sun, 02 Feb 2020 09:10:06 +0000
Message-ID: <79081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79081
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I was trying to setup a nginx vhost using phpfpm, I followed the documentation and ended up with this: https://github.com/Th0rgal/vps-thor-nixos/blob/master/web.nix
I created an index.php file in order to test the php installation and I noticed two things:
When I connect to https://goblinmc.fr/, it doesn't find the index.php
When I connect to https://goblinmc.fr/index.php, it doesn find the index.php but show it to me as a text file (like if php wasn't running). But according to Wappalyzer, php is detected.

**To Reproduce**
Steps to reproduce the behavior:
1. Copy web.nix from https://github.com/Th0rgal/vps-thor-nixos/blob/master/web.nix
2. Create an index.php file with php info inside
3. Rebuild switch and connect to the server

**Expected behavior**
Php should work.

**Screenshots**
https://zupimages.net/up/20/05/63zl.png

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.16, NixOS, 19.09.1993.d3d2de8b99b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1993.d3d2de8b99b"`
 - channels(thomas): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79081
