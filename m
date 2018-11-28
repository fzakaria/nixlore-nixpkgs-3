From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 crash at end of nixos-rebuild switch --upgrade
Date: Wed, 28 Nov 2018 18:51:12 +0000
Message-ID: <44344.c442561504@nixpkgs.nixlore.dev>
In-Reply-To: <44344@nixpkgs.nixlore.dev>
References: <44344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44344#issuecomment-442561504
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem still reproducible.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.82, NixOS, 18.09.1436.a7fd4310c0c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1436.a7fd4310c0c, nixos-hardware, nixos-unstable-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
