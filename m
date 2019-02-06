From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix upgrade-nix downgrades nix
Date: Wed, 06 Feb 2019 20:22:12 +0000
Message-ID: <55360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55360
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`nix upgrade-nix` downgraded nix from 2.2.1 to 2.2.

### Steps to reproduce
1. Use `curl https://nixos.org/nix/install | sh` to install nix on a new linux system (aarch64 in my case). It downloads and installs nix 2.2.1.
2. Run `nix upgrade-nix`: it installs nix 2.2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55360
