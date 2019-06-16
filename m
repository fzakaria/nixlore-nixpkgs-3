From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.6.2 -> 3.8.0
Date: Sun, 16 Jun 2019 01:39:57 +0000
Message-ID: <63180.rc294064415@nixpkgs.nixlore.dev>
In-Reply-To: <63180.rc294064243@nixpkgs.nixlore.dev>
References: <63180@nixpkgs.nixlore.dev> <63180.rc294064243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63180#discussion_r294064415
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

Hm it was already in `buildInputs` so I think I might of thought it was an auto feature (and those aren't even enabled).
