From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use buildRustCrate?
Date: Fri, 15 Dec 2017 19:29:02 +0000
Message-ID: <32720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32720
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

From [this post](https://pijul.org/2017/12/12/buildrustcrate/) I read that there is a thing called `buildRustCrate` in nixpkgs now. The post links [this file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-crate.nix) as a resource. But I am not much more knowledgeable after reading it.

**How to use buildRustCrate**? There's documentation missing (at least I did not find any on nixos.org).

And, to include this somewhere: Is this build on `carnix`? Because I just used carnix to create a `build.nix` file for my rust project and it errors with `"Nix daemon out of memory"` after several seconds evaluating (on a 16GB RAM machine).

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.2, NixOS, 18.03pre122666.afe9649210c (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre122666.afe9649210c"`
 - channels(m): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32720
