From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: init
Date: Sat, 14 Oct 2017 01:54:22 +0000
Message-ID: <30397.c336601698@nixpkgs.nixlore.dev>
In-Reply-To: <30397@nixpkgs.nixlore.dev>
References: <30397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30397#issuecomment-336601698
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two outputs:

$ ./result/bin/nix-info
> system: "x86_64-linux", multi-user?: daemon, version: nix-env (Nix) 1.11.15, channels(root): "nixos-17.09.1547.2231575a7d", channels(grahamc): "fizzbuzz-17.03.1775.56da88a298", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

$ ./result/bin/nix-info -m
 - system: `"x86_64-linux"`
 - uname -srvm: `Linux 4.9.53 #1-NixOS SMP Thu Oct 5 07:44:17 UTC 2017 x86_64`
 - multi-user?: `daemon`
 - sandbox: `build-use-sandbox = true`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.1547.2231575a7d"`
 - channels(grahamc): `"fizzbuzz-17.03.1775.56da88a298"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
