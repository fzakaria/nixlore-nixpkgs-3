From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Thu, 08 Mar 2018 23:14:20 +0000
Message-ID: <36274.rc173322532@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173322532
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -577,14 +581,53 @@ sub multiLineList {
> [...]
> +  # nix-env by running it directly from the nixpkgs tree like so
> +  #
> +  # \$ nix-env -f ./default.nix -qaP | grep wget
> +
>    # Some programs need SUID wrappers, can be configured further or are
> -  # started in user sessions.
> +  # started in user sessions. Those usually can be configured with
> +  # options under programs.<name> subtree.

Maybe add `See man configuration.nix.`
