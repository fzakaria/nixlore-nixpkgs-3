From: "Avanesov79" <Avanesov79@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-user-dirs contains no options for configuring the directories it manages.
Date: Sun, 12 Jun 2016 21:39:52 +0000
Message-ID: <16200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16200
X-GitHub-Login: Avanesov79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

xdg-user-dirs contains no options for configuring the directories it manages. The only options are the defaults. The system default should be configurable via configuration.nix.
### Steps to reproduce

Install nixos with xdg-user-dirs
## Technical details
- System: (NixOS: `16.03`)
- Nix version: 1.11.2 (run `nix-env --version`)
- Nixpkgs version: xdg-user-dirs-0.15 (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16200
