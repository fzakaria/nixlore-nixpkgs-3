From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Fri, 26 Apr 2019 18:11:10 +0000
Message-ID: <60151.rc279052467@nixpkgs.nixlore.dev>
In-Reply-To: <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r279052467
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +in
> +{
> +  options.services.mautrix-telegram = {
> +    enable = mkEnableOption "Mautrix-telegram, a bridge between Matrix and Telegram";
> +
> +    configOptions = mkOption {
> +      type = types.attrs;

(feel free to ignore) Another candidate for NixOS/rfcs#42
