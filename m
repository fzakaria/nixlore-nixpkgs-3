From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox doesn't build (store corruption?)
Date: Mon, 30 Apr 2018 16:54:37 +0000
Message-ID: <39730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39730
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Fails with chmod permission error on any build.
https://pastebin.com/qAz7yyP6

Derivation contains: 
https://pastebin.com/5yyi37qQ

As noted by chat members, my derivation' hash differs from their, and however builds on their systems, but not mine. If you want try building it: http://ge.tt/6zzdEdp2

The question is: how can we note that the system is corrupted and how we can repair it? 

### Steps to reproduce

* I don't know. That's something about cosmic radiation.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.83, NixOS, 17.09.3047.8bce347f02f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3243.bca2ee28db4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39730
