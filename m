From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HylaFAX+: init at 5.5.8
Date: Sat, 15 Oct 2016 20:17:33 +0000
Message-ID: <19392.rc83539452@nixpkgs.nixlore.dev>
In-Reply-To: <19392.patch.31a5b0d2e3dd@nixpkgs.nixlore.dev>
References: <19392@nixpkgs.nixlore.dev> <19392.patch.31a5b0d2e3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392#discussion_r83539452
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafaxp.nix b/nixos/modules/services/networking/hylafaxp.nix
> @@ -0,0 +1,262 @@
> [...]
> +        Be sure to copy the results to configuration.nix!
> +      '';
> +    };
> +
> +    services.hylafaxp.pagesizes = mkOption {
> +      type = types.lines;
> +      default = ''
> +        #	$Id: pagesizes.in 2 2005-11-11 21:32:03Z faxguy $

This file did not change since 2005. Do you think it is necessary to provide an option to change it?
