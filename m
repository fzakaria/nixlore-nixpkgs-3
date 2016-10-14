From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing default profile in a fresh install of 16.09
Date: Fri, 14 Oct 2016 02:00:03 +0000
Message-ID: <19537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19537
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have just installed NixOS 16.09 in a VM on WMware Workstation (not sure if it matters) using the standard installation DVD image. After the install the link /root/.nix-profile is created but its target /nix/var/nix/profiles/default does not exist so the link points nowhere.
### Steps to reproduce

Install NixOS 16.09 according to the instructions (partition, format, nixos-install, etc)
## Technical details
- System: 16.09.741.354fd37 (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 16.09.741.354fd37

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19537
