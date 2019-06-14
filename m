From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Fri, 14 Jun 2019 08:11:38 +0000
Message-ID: <60151.rc293702202@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc291404346@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc291404346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r293702202
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +in
> +{
> +  options.services.mautrix-telegram = {
> +    enable = mkEnableOption "Mautrix-telegram, a bridge between Matrix and Telegram";
> +
> +    configOptions = mkOption {

I can do that but the exemple will be long !
