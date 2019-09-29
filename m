From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option is already decklared
Date: Sun, 29 Sep 2019 04:51:42 +0000
Message-ID: <69913.c536248865@nixpkgs.nixlore.dev>
In-Reply-To: <69913@nixpkgs.nixlore.dev>
References: <69913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69913#issuecomment-536248865
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my actual config here - https://github.com/rndd-AK/configs_for_laptop/tree/master/nixos

-bash-4.4$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.16, NixOS, 19.03.173522.021d733ea3f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173522.021d733ea3f"`
 - channels(rndd): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
