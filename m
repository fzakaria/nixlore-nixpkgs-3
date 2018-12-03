From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom: Failed to spawn command
Date: Mon, 03 Dec 2018 04:50:09 +0000
Message-ID: <40715.c443588317@nixpkgs.nixlore.dev>
In-Reply-To: <40715@nixpkgs.nixlore.dev>
References: <40715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40715#issuecomment-443588317
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can still reproduce this problem.

cc maintainer @Synthetica9 @ysndr

Atom 1.30.0

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.84, NixOS, 18.09.1446.db561c90ef3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.09.1446.db561c90ef3, nixos-hardware, nixos-unstable-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
