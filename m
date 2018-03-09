From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 15:43:35 +0000
Message-ID: <36274.rc173485288@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173485288
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
> +  #
> +  # services.xserver.displayManager.auto = {
> +  #   enable = true;
> +  #   user = "me";
> +  # };
> +
> +  # If you're in a hurry, you may stop editing your configuration.nix now
> +  # and completely ignore everything below.

:-1: this file will be immediately out of date because nothing can update it. We shouldn't be talking about best practices or general techniques. This belongs in other documentation elsewhere. The parts about unfree software are universally true. The remainder of this should definitely not be in this config file, but instead in the documentation or wiki.
