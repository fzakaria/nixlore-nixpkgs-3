From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Fri, 24 Apr 2020 06:21:22 +0000
Message-ID: <85862.rc414323861@nixpkgs.nixlore.dev>
In-Reply-To: <85862.rc414129519@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.rc414129519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r414323861
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -464,7 +464,7 @@ in
>        };
>  
>        stateDir = mkOption {
> -        default = "/var/spool/nginx";
> +        default = null;
>          description = "
>            Directory holding all state for nginx to run.
>          ";

Fixed, thanks.
