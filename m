From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Thu, 16 May 2019 20:37:50 +0000
Message-ID: <60646.rc284887600@nixpkgs.nixlore.dev>
In-Reply-To: <60646.rc280246019@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.rc280246019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r284887600
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -442,10 +437,10 @@ in
>          ";
>        };
>  
> -      stateDir = mkOption {
> -        default = "/var/spool/nginx";
> +      stateDirName = mkOption {

It is possible to leave use custom folder?
