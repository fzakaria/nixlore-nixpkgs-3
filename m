From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm-status: add module
Date: Fri, 18 Jan 2019 16:02:39 +0000
Message-ID: <51319.rc249095377@nixpkgs.nixlore.dev>
In-Reply-To: <51319.rc248084693@nixpkgs.nixlore.dev>
References: <51319@nixpkgs.nixlore.dev> <51319.rc248084693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51319#discussion_r249095377
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm-status.nix b/nixos/modules/programs/dwm-status.nix
> @@ -0,0 +1,76 @@
> [...]
> +        default = false;
> +        description = ''
> +          Whether to enable dwm-status user service.
> +        '';
> +      };
> +
> +      order = mkOption {
> +        type = types.listOf types.str;

Great idea, didn't come up with the idea of an enum!
