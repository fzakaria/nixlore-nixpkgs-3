From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnujump: crashes with segmentation fault
Date: Tue, 05 May 2020 08:44:38 +0000
Message-ID: <86906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86906
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gnujump immediately crashes with a segmentation fault after starting. Before the crash, for a short time a black window opens.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-shell -p gnujump --run gnujump

**Expected behavior**
gnujump should not crash.

**Screenshots**
[video here](https://www.speicherleck.de/iblech/stuff/gnujump-crashes.mkv)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@fgaz 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.5, NixOS, 20.09pre222244.22a3bf9fb9e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre222244.22a3bf9fb9e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86906
