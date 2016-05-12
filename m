From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.loader.grub.configurationName unused?
Date: Thu, 12 May 2016 16:54:20 +0000
Message-ID: <15416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15416
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Setting `boot.loader.grub.configurationName` in `/etc/nixos/configuration.nix` to anything still generates an entry named `NixOS - Default` in GRUB.
## Technical details
- System: `16.09pre82105.7465bcd (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre82105.7465bcd"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15416
