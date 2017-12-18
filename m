From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: solvespace release-17.09
Date: Mon, 18 Dec 2017 18:15:26 +0000
Message-ID: <32819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32819
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Absent white char fild for numeric input

### Steps to reproduce
release-17.09
run solvespace
draw any object (for example select cirlcle from left panel or click c and grag left mouse)
set dim for it (select circle with left mouse then select distance/diametr from left panel or click d)
double left mouse on dim fild - must be open white fild with editable black char, but white fild absent - otherwise it works correctly - can be edited in blind.

## Technical details
As there are absent white fields of the drop-down menu, can be suggested that this is the same bug from gtk3 (solvespace gtk2 ver does not have such bugs)
If drag left mouse on fild it stay be normal (white fild black char), after rel left mouse fild stay black

system: "x86_64-linux", 
multi-user?: yes, 
version: nix-env (Nix) 1.11.15, 
channels(root): "nixos-17.09.2378.af7e47921c4", 
nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32819
