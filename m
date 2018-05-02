From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnunet: create switch for package.
Date: Wed, 02 May 2018 13:32:56 +0000
Message-ID: <39681.rc185496300@nixpkgs.nixlore.dev>
In-Reply-To: <39681.patch.c3dba0b7a79c@nixpkgs.nixlore.dev>
References: <39681@nixpkgs.nixlore.dev> <39681.patch.c3dba0b7a79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39681#discussion_r185496300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
> @@ -102,6 +102,13 @@ in
>          };
>        };
>  
> +      package = mkOption {
> +        default = pkgs.gnunet;
> +        defaultText = "pkgs.gnunet";
> +        description = "Overridable attribute of the gnunet package to use.";

I think this is usually just "Gnunet package to use."
