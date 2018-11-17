From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops broken in master
Date: Sat, 17 Nov 2018 18:58:10 +0000
Message-ID: <50419.c439639526@nixpkgs.nixlore.dev>
In-Reply-To: <50419@nixpkgs.nixlore.dev>
References: <50419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50419#issuecomment-439639526
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 nixops not worked in latest commit

```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.19, NixOS, 19.03.git.41391e9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixos-19.03pre159478.44f24a1b8c4"`
 - channels(home): `"nixos-18.09pre150245.ecd9d74d973"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
error:
```
error: anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/lib/testing.nix:1:1 called without required argument 'pkgs', at /nix/store/gqnkwh6m77l4g6gwjma60nlwszwzk571-nixops-1.6.1pre2622_f10999a/share/nix/nixops/eval-machine-info.nix:9:6
error: evaluation of the deployment specification failed

```
