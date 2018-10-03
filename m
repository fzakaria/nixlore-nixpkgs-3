From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspend to RAM gone in 18.09?
Date: Wed, 03 Oct 2018 14:08:02 +0000
Message-ID: <47760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47760
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It used to be possible to press Alt-F2 in Plasma5, and then type Suspend which would then complete to Suspend to RAM. This is no longer possible. 

Similarly, in the K menu, there is also no option anymore to suspend to RAM.

## Workaround
Press sleep function key (which likely calls some systemd thing). 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.73, NixOS, 18.09.git.3e44d2f (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47760
