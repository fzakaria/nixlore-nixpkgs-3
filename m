From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su problem
Date: Sat, 06 Jul 2019 18:49:37 +0000
Message-ID: <64307.c508946615@nixpkgs.nixlore.dev>
In-Reply-To: <64307@nixpkgs.nixlore.dev>
References: <64307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64307#issuecomment-508946615
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[rndd@core:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.14, NixOS, 19.09pre183832.20b993ef2c9 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre183832.20b993ef2c9"`
 - channels(rndd): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
