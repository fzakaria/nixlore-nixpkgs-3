From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: browserpass 2.0.13 on NixOS 17.09
Date: Tue, 20 Mar 2018 09:54:18 +0000
Message-ID: <37426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37426
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The browserpass extension broke backward compatibility with its host app, which must be upgraded in order to continue working.

In NixOS 17.09, the host app version has not been upgraded (see https://github.com/NixOS/nixpkgs/pull/37387 for the master branch).

### Steps to reproduce

Try to use the browserpass extension on NixOS 17.09...
You get message "Error: Native host has exited"

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.85, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37426
