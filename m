From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox-pro: fix missing icons, autostart and clean up dir layout
Date: Sun, 08 Dec 2019 17:04:12 +0000
Message-ID: <75269.rc355200170@nixpkgs.nixlore.dev>
In-Reply-To: <75269.rc355200047@nixpkgs.nixlore.dev>
References: <75269@nixpkgs.nixlore.dev> <75269.rc355200047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75269#discussion_r355200170
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
> @@ -16,22 +16,28 @@ stdenv.mkDerivation rec {
> [...]
>  
>    desktopItem = makeDesktopItem {
>      name = "rambox-pro";
>      exec = "ramboxpro";
> +    icon = "ramboxpro";
>      type = "Application";
>      desktopName = "Rambox Pro";
> +    caterogies = "Network;";

Yep, my bad. :(
