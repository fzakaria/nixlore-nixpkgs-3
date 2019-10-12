From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicate entries on systemsettings with Plasma 5.16 (19.09)
Date: Sat, 12 Oct 2019 09:55:46 +0000
Message-ID: <71023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71023
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After upgrading to 19.09 (and thus plasma desktop 5.16), started to see duplicate elements on systemsettings. strace didn't show different nix store paths for the duplicate elements (like breeze or oxygen themes) but they're listed 2/3 times. 

**To Reproduce**
Steps to reproduce the behavior:
1. (Optional, to be sure this is not a caching issue) Create a new user
2. Login to plasma5 desktop
3. Open systemsettings > Look and feel section

**Screenshots**
![image](https://user-images.githubusercontent.com/307899/66699398-d6175f80-ece6-11e9-904c-9b8539139a0d.png)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.5, NixOS, 19.09.741.dbad7c7d59f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.741.dbad7c7d59f"`
 - channels(gurkan): `"home-manager-19.09, nixos1909-19.09.741.dbad7c7d59f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71023
