From: "dimatomp" <dimatomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to install OpenJFX (JavaFX for OpenJDK) and use it for development
Date: Tue, 05 Jul 2016 12:43:59 +0000
Message-ID: <16727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16727
X-GitHub-Login: dimatomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Subj. Currently there is no way to install it via `nix-env` (or I have not found it)
### Steps to reproduce
1. `nix-env -i openjdk idea-community`
2. Run `idea-community`, open a JavaFX project
3. Set project SDK path to `~/.nix-profile/lib/openjdk`
4. Observe that idea fails to build the project or highlight javafx code
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

16.03.973.8bf31d7 (Emu)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

nixos-16.03: 16.03.973.8bf31d7
nixos-unstable: 16.09pre85639.453086a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16727
