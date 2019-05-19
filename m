From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint: added a fork for Lenovo ThinkPad
Date: Sun, 19 May 2019 20:04:05 +0000
Message-ID: <61546.rc285395559@nixpkgs.nixlore.dev>
In-Reply-To: <61546.rc285363467@nixpkgs.nixlore.dev>
References: <61546@nixpkgs.nixlore.dev> <61546.rc285363467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61546#discussion_r285395559
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -25,6 +25,16 @@ in
>          '';
>        };
>  
> +      package = mkOption {
> +        type        = types.package;

fixed
