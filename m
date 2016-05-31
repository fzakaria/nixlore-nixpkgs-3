From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox broken with latest kernel on NixOS 16.03
Date: Tue, 31 May 2016 19:47:41 +0000
Message-ID: <15877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15877
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[Virtualbox is broken](https://hydra.nixos.org/job/nixos/release-16.03/nixpkgs.linuxPackages_latest.virtualbox.x86_64-linux) for `NixOS 16.03` if running latest Linux kernel with `linuxPackages_latest`. Would it be possible to bump the Version in 16.03?
### Steps to reproduce

1) Choose `linuxPackages_latest` (4.6 series)
2) Set `virtualisation.virtualbox.host.enable = true`
## Technical details
- System: (NixOS: `16.03`)
- Nix version: (run `nix-env (Nix) 1.11.2`)
- Nixpkgs version: (run `"16.03.886.0068260"`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15877
