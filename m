From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: 2.6.8 -> 2.6.9
Date: Thu, 13 Jul 2017 03:41:02 +0000
Message-ID: <27278.rc127121929@nixpkgs.nixlore.dev>
In-Reply-To: <27278.rc126400771@nixpkgs.nixlore.dev>
References: <27278@nixpkgs.nixlore.dev> <27278.rc126400771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27278#discussion_r127121929
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/bochs/default.nix b/pkgs/applications/virtualization/bochs/default.nix
> @@ -1,10 +1,49 @@
> [...]
>  , pkgconfig, libtool
>  , gtk2, mesa, readline, libX11, libXpm
>  , docbook_xml_dtd_45, docbook_xsl
>  , sdlSupport ? true, SDL2 ? null
> -, termSupport ? true , ncurses ? null
> +, termSupport ? true, ncurses ? null
>  , wxSupport ? true, wxGTK ? null
> +# A plethora of configurable options

So I will write a giant configureFlags!
