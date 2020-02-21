From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium not working with xmonad?
Date: Fri, 21 Feb 2020 19:07:38 +0000
Message-ID: <80749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80749
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using Nix I installed vscodium using these instructions: https://nixos.wiki/wiki/VSCodium , and it is not working with xmonad without a desktop environment, maybe xmonad is missing some functionality?

### Steps to reproduce

the maintainers of vscodium tell me that this is a nix related issue and sent me here, so here's the link: https://github.com/VSCodium/vscodium/issues/341

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80749
