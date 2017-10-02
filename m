From: "moredhel" <moredhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Mon, 02 Oct 2017 08:55:35 +0000
Message-ID: <29865.rc142085774@nixpkgs.nixlore.dev>
In-Reply-To: <29865.rc142033773@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.rc142033773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r142085774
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

I had forgotten to update the example to accurately portray the expected type: https://github.com/NixOS/nixpkgs/pull/29865/files#diff-beb91534bbf628b6e0727a0bb7d14c4aR25
