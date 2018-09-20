From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build dwarf fortress 0.44.12
Date: Thu, 20 Sep 2018 18:40:13 +0000
Message-ID: <46914.c423289930@nixpkgs.nixlore.dev>
In-Reply-To: <46914@nixpkgs.nixlore.dev>
References: <46914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46914#issuecomment-423289930
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.8, NixOS, 18.09beta419.d3905a3ddf5 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09beta432.6ec64973bc3, nixos-unstable-19.03pre152924.5664e64a015"`
 - channels(addy): `"nixos-18.03, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
