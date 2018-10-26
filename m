From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma5 task manager is too slow
Date: Fri, 26 Oct 2018 16:00:32 +0000
Message-ID: <49162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49162
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is probably an upstream issue, but since we don't know that yet:

When I click on Konsole (I have 50 terminals open) in the task manager, I have to wait 2-3 seconds, before the menu with the items and the scrollbar exists allowing me to select the Konsole instance of interest. I suspect quadratic scaling in this feature, which makes it too slow for interactive use. 

### Steps to reproduce
Create 50 instances of Konsole and try to switch to the lowest one.

## Technical details
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.1.1, nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49162
