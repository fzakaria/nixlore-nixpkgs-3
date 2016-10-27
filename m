From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't find Firefox in GNOME on Fedora
Date: Thu, 27 Oct 2016 18:24:34 +0000
Message-ID: <19934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19934
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is definitely a stupid question, so please have patience. I'm trying nix on a non-NixOS distribution (Fedora) for the first time, and have installed Firefox with Nix and uninstalled it via dnf. However, Firefox no longer appears in the Gnome menu. Is there a way to fix this?
### Steps to reproduce
1. Install any X program on another distribution while using GNOME
2. Look for it in the menu
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: "17.03pre94297.6dc6147"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19934
