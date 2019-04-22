From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Atom on Pantheon: can't delete file
Date: Mon, 22 Apr 2019 02:21:05 +0000
Message-ID: <60000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60000
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![Screenshot from 2019-04-21 23-24-31](https://user-images.githubusercontent.com/91113/56479414-9a2cdb80-64b5-11e9-8284-99457fe059fd.png)

`Is gvfs-trash installed?`

Should it get added to the runtime dependencies?

cc @worldofpeace 

### Steps to reproduce

1. open atom
2. try to delete a file

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172311.454eea84a75 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.172311.454eea84a75, nixos-hardware, nixos-unstable-19.09pre175916.1fc591f9a5b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60000
