From: "moredhel" <moredhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Tue, 03 Oct 2017 10:22:03 +0000
Message-ID: <29865.rc142363812@nixpkgs.nixlore.dev>
In-Reply-To: <29865.rc142033773@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.rc142033773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r142363812
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -0,0 +1,122 @@
> [...]
> +    else
> +    cfg.configFile;
> +
> +in {
> +  options.services.traefik = {
> +    enable = mkEnableOption "Traefik web server";
> +
> +    configFile = mkOption {

Sorry, https://github.com/NixOS/nixpkgs/issues/24288. Wrong link
