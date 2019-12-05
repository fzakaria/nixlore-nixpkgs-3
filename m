From: "Dil3mm4" <Dil3mm4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JDK issues
Date: Thu, 05 Dec 2019 18:06:28 +0000
Message-ID: <75055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75055
X-GitHub-Login: Dil3mm4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Build halt.

**To Reproduce**
Steps to reproduce the behavior:
1. get an Android ROM source (LineageOS/PixelExperience whatever) 
2. . build/envsetup.sh && breakfast
3.. select your target 
4.. make otapackage 

**Expected behavior**
Build should complete.

**Additional context**
Current nix script used https://pastebin.com/xT7YNUvj 
Error:https://hastebin.com/pecaporapi.bash 
NixOS version: 19.09.1487.1be199f0594

Tried to switch to other versions of jdk as well, oracle's and open, headless and non-headless, no change.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.1487.1be199f0594 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1487.1be199f0594"`
 - channels(linuxct): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75055
