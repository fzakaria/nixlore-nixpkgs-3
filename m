From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Sun, 01 Oct 2017 16:19:43 +0000
Message-ID: <29865.rc142033773@nixpkgs.nixlore.dev>
In-Reply-To: <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r142033773
X-GitHub-Login: Mic92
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

What is your use case for this option?
