From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom: problems with git integration
Date: Mon, 09 Apr 2018 21:23:36 +0000
Message-ID: <32794.c379898501@nixpkgs.nixlore.dev>
In-Reply-To: <32794@nixpkgs.nixlore.dev>
References: <32794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32794#issuecomment-379898501
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible after 18.03 release.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.03.131807.489a14add9a, nixos-hardware, unstable-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

It was fixed before, but it seems the path has changed.

https://github.com/NixOS/nixpkgs/blob/release-18.03/pkgs/applications/editors/atom/default.nix#L35-L36

https://github.com/NixOS/nixpkgs/pull/28446
