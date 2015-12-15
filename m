From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs.slurm-llnl: 14-11-5-1 -> 15-08-5-1
Date: Tue, 15 Dec 2015 22:06:00 +0000
Message-ID: <11756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11756
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @jagajaga 

Currently, on a system that follow https://nixos.org/channels/nixos-15.09 I cannot install `slurm`. Nix cannot download it at `http://www.schedmd.com/download/latest/slurm-14.11.5.tar.bz2` (and I cannot get it at `https://github.com/SchedMD/slurm/archive/slurm-14-11-5-1.tar.bz2` where current version of `nixpkgs` points). What would b the proper procedure to follow to fix the stable channel ? Find a suitable download URL (`https://github.com/SchedMD/slurm/archive/slurm-14-11-5-1.zip` seems to be fine) or update to 15-08-5 ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11756
base-commit: 3ebd2df8ddaa46942441bbc6a931a257ea2518e8
