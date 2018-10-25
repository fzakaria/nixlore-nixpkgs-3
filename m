From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hugo: Update to 0.49.2
Date: Thu, 25 Oct 2018 22:04:19 +0000
Message-ID: <49125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49125
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hugo 0.49.2 contains features that are required by several themes. It also requires Go 1.11, which ~~status in nixpkgs is unknown to me~~ seems to be present in nixpkgs.

I'm asking to update the package, as I was unable to figure out how to do it myself.

### Steps to reproduce
`nix-shell -p hugo --run "hugo version"` returns 0.47.1, which is outdated

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 19.03pre155751.45a419ab5a2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre155751.45a419ab5a2"`
 - channels(kisik21): `"nixos-19.03pre151837.ca2ba44cab4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49125
