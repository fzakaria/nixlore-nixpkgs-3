From: "moredhel" <moredhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add setting to configure group for systemd in Traefik
Date: Fri, 09 Feb 2018 09:30:54 +0000
Message-ID: <34749.rc167177656@nixpkgs.nixlore.dev>
In-Reply-To: <34749.rc167069061@nixpkgs.nixlore.dev>
References: <34749@nixpkgs.nixlore.dev> <34749.rc167069061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34749#discussion_r167177656
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -64,6 +64,12 @@ in {
>        '';
>      };
>  
> +    group = mkOption {
> +      default = "docker";

ah yes, sorry. That was meant to be traefik. Good catch
