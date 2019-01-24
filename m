From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm-status: add module
Date: Thu, 24 Jan 2019 18:59:39 +0000
Message-ID: <51319.rc250736051@nixpkgs.nixlore.dev>
In-Reply-To: <51319.rc250388329@nixpkgs.nixlore.dev>
References: <51319@nixpkgs.nixlore.dev> <51319.rc250388329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51319#discussion_r250736051
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm-status.nix b/nixos/modules/programs/dwm-status.nix
> @@ -0,0 +1,76 @@
> [...]
> +        description = ''
> +          Whether to enable dwm-status user service.
> +        '';
> +      };
> +
> +      order = mkOption {
> +        type = types.listOf (types.enum [ "audio" "backlight" "battery" "cpu_load" "network" "time" ]);
> +        description = ''

Hmm alright let's leave it without at default
