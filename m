From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Wed, 15 Aug 2018 13:06:25 +0000
Message-ID: <44341.rc210261197@nixpkgs.nixlore.dev>
In-Reply-To: <44341.rc207386258@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev> <44341.rc207386258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#discussion_r210261197
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann.nix b/nixos/modules/services/monitoring/riemann.nix
> @@ -64,6 +93,12 @@ in {
>            Extra Java options used when launching Riemann.
>          '';
>        };
> +      environment = mkOption {

I'd rather not have this (the new environment option).
