From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solvespace release-17.09
Date: Fri, 19 Jan 2018 12:09:20 +0000
Message-ID: <32819.c358948458@nixpkgs.nixlore.dev>
In-Reply-To: <32819@nixpkgs.nixlore.dev>
References: <32819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32819#issuecomment-358948458
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,@jtojnar
1. Yes, it was fixed in last year
2. Why `nix-shell -p nix-info --run "nix-info -m"` instead `nix-info -m`?
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.68, NixOS, 17.09.2378.af7e47921c4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
