From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: add RoutingPolicyRules-related options
Date: Sat, 29 Feb 2020 18:56:32 +0000
Message-ID: <81405.rc386048011@nixpkgs.nixlore.dev>
In-Reply-To: <81405.patch.9897d83f5863@nixpkgs.nixlore.dev>
References: <81405@nixpkgs.nixlore.dev> <81405.patch.9897d83f5863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81405#discussion_r386048011
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -535,6 +550,23 @@ let
>      };
>    };
>  
> +  routingPolicyRulesOptions = {
> +    options = {
> +      routingPolicyRuleConfig = mkOption {
> +        default = { };
> +        # TODO dd example

Damn, forgot that. Fixing it ><
