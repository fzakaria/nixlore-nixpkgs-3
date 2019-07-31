From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOs Unstable channel nixos-19.09 update failed with exit code 2
Date: Wed, 31 Jul 2019 15:08:19 +0000
Message-ID: <65665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65665
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Failure during update

**To Reproduce**
Steps to reproduce the behavior:
nixos-rebuild switch --upgrade

**Expected behavior**
Update packages

**Screenshots**
nixos-rebuild switch --upgrade 

unpacking channels...
/nix/store/gr42yrzyrcrvdhgp8z7ana123wzwpilr-xz-5.2.4-bin/bin/xz: (stdin): Compressed data is corrupt
/nix/store/0z365v65gma5zakqa58gnzi3m961pk3i-gnutar-1.32/bin/tar: Skipping to next header
/nix/store/0z365v65gma5zakqa58gnzi3m961pk3i-gnutar-1.32/bin/tar: Exiting with failure status due to previous errors
builder for '/nix/store/66r1zbxbx6m3xdivv8c2cg4bbk068fcz-nixos-19.09pre186857.239fffc90d7.drv' failed with exit code 2
error: build of '/nix/store/66r1zbxbx6m3xdivv8c2cg4bbk068fcz-nixos-19.09pre186857.239fffc90d7.drv' failed
error: program '/nix/store/zsnd2vfw6a1kdwmwrxp4hfbw4fq3wwwn-nix-2.2.2/bin/nix-env' failed with exit code 100

**Additional context**
Regular daily update

**Metadata**
nix run nixpkgs.nix-info -c nix-info -m

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.09pre185259.362be9608c3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre185259.362be9608c3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65665
