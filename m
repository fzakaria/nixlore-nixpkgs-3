From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Fri, 13 Dec 2019 14:40:08 +0000
Message-ID: <75247.rc357675780@nixpkgs.nixlore.dev>
In-Reply-To: <75247.rc357629949@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.rc357629949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r357675780
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -35,6 +23,26 @@ in {
> [...]
> +      type = types.bool;
> +      default = false;
> +      example = "true";
> +      description = ''
> +        Make use of the wrapGAppsHook wrapper to execute sway with
> +        required environment variables for GTK applications.
> +      '';
> +    };

I've implemented the second proposition here :).
