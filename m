From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nautilus does not load its extension
Date: Sat, 23 Apr 2016 07:03:00 +0000
Message-ID: <14917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14917
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nautilus cannot find its extensions when started from GNOME-Shell.

If I start it from GNOME-Terminal, it find them though.
### Steps to reproduce
- Start nautilus from GNOME-Shell
- The terminal & file-roller extensions are missing (right click on a folder/archive, extensions should be in the context menu)
## Technical details
- NixOS: 16.09.git.d167450M (Flounder)
- nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14917
