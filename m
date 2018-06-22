From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: purescript not being built on Hydra
Date: Fri, 22 Jun 2018 04:03:55 +0000
Message-ID: <42358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42358
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

PureScript is not being built on Hydra. I think it might have been disabled in the past, but it seems to build cleanly now and I would like to re-enable it.

### Steps to reproduce

```bash
$ nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/9185df5f9dd0e312aa39a6fd6599b73b81c651f2.tar.gz -A 'haskellPackages.purescript'
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132584.7295e175bf6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(vaibhavsagar): `"nixpkgs-unstable-18.09pre135090.c86c9b202e4"`
 - channels(root): `"nixos-18.03.132584.7295e175bf6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42358
