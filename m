From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Black screen after opening the lid when VirtualBox is installed
Date: Wed, 29 Jun 2016 21:52:46 +0000
Message-ID: <16609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16609
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I enable `virtualisation.virtualbox.host.enable = true;` the screen stays black after closing and opening the lid. I haven't found any key combinations that seem to have any effect.

Rebuilding without VirtualBox and rebooting solves the issue.

This is on a Lenovo ThinkPad Carbon X1 (4th gen, Skylake) and I'm using Gnome 3.
## Technical details
- System: `16.03.948.a96c308 (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.03.948.a96c308`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16609
