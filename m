From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FSharp is out of date
Date: Fri, 26 Apr 2019 04:58:33 +0000
Message-ID: <60242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60242
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

FSharp has two outputs, one for 4.0.0 and one for 4.1

I do not know enough about Nix at the present to try and make a new output for the most recent 4.5. If somebody is free, could this be done?

Thanks.

## Technical details

brettg@guixsd ~/Repos/fst [env]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/n8ryapl9c33h9w7ffrk7s592ah38a7cj-nix-info
copying path '/nix/store/n8ryapl9c33h9w7ffrk7s592ah38a7cj-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36-gnu`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(brettg): `"nixpkgs-19.09pre177248.ed1b59a98e7"`
 - nixpkgs: `/home/brettg/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60242
