From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.6.2 -> 3.8.0
Date: Sun, 16 Jun 2019 01:37:07 +0000
Message-ID: <63180.rc294064379@nixpkgs.nixlore.dev>
In-Reply-To: <63180.rc294064243@nixpkgs.nixlore.dev>
References: <63180@nixpkgs.nixlore.dev> <63180.rc294064243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63180#discussion_r294064379
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gthumb/default.nix b/pkgs/applications/graphics/gthumb/default.nix
> @@ -1,31 +1,83 @@
> [...]
> +    libwebp
> +    webkitgtk
>    ];
>  
> -  enableParallelBuilding = true;
> -
> -  configureFlags = [
> -    "--enable-libchamplain"

My thought was to just disable it as well, but since we've had it before we should keep it enabled :+1:
