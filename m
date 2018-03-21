From: "cpakkala" <cpakkala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extraGroups not working
Date: Wed, 21 Mar 2018 19:04:36 +0000
Message-ID: <37590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37590
X-GitHub-Login: cpakkala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Any changes to users' extraGroups does not appear in /etc/group.  It used to work for me; I'm not sure what changed since adding my last group.  nixos-rebuild does not report any issues.

### Steps to reproduce
Add any new group to users.users.myuser.extraGroups and do a nixos-rebuild switch.

## Technical details                                                                                                               
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3189.fd016e362da (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3189.fd016e362da"`
 - channels(kyndig): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37590
