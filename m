From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssb-patchwork crashes when trying to change profile picture
Date: Tue, 31 Dec 2019 15:24:38 +0000
Message-ID: <76743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76743
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When clicking on "Profile > Edit your profile > Choose profile image", `ssb-patchwork` crashes.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.ssb-patchwork`
2. Profile > Edit your profile > Choose profile image
3. :boom: 

**Expected behavior**
A file browser window shows up

**Screenshots**
x.

**Additional context**
* I'm running i3.
* ssb-patchwork 3.17.1
* This is not a regression, it has been broken for a wihle

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 19.09.1484.84586a4514d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1484.84586a4514d, nixos-hardware"`
 - channels(asymmetric): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76743
