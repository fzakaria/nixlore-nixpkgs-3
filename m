From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.ModSecurity-beta: 2017-06-17 -> 2017-08-23
Date: Sat, 09 Dec 2017 16:16:15 +0000
Message-ID: <32449.rc155926182@nixpkgs.nixlore.dev>
In-Reply-To: <32449.patch.2c7912ce4938@nixpkgs.nixlore.dev>
References: <32449@nixpkgs.nixlore.dev> <32449.patch.2c7912ce4938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32449#discussion_r155926182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -47,12 +47,12 @@
>      '';
>    };
>  
> -  modsecurity-beta = {
> +  modsecurity-nginx = {

the stable version above is called `modsecurity`. Renaming this one to `modsecurity-nginx` will lead to confusion.
