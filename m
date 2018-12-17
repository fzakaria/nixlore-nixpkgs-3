From: "ryanholbrook" <ryanholbrook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash.bashrc
Date: Mon, 17 Dec 2018 09:57:00 +0000
Message-ID: <52431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52431
X-GitHub-Login: ryanholbrook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On my machine (Ubuntu 18.04.1 LTS) the nix installer doesn't detect my bash shell profile.

### Steps to reproduce

Multi-user install: `sh <(curl https://nixos.org/nix/install) --daemon`

Symlinking `/etc/bash.bashrc` to `/etc/bashrc` seems to have fixed the problem.

## Technical details

` - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-42-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixpkgs-19.03pre161900.61c3169a0e1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52431
