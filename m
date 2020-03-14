From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phodav: 2.3 -> 2.4
Date: Sat, 14 Mar 2020 06:41:26 +0000
Message-ID: <82040.rc392562505@nixpkgs.nixlore.dev>
In-Reply-To: <82040.rc389370967@nixpkgs.nixlore.dev>
References: <82040@nixpkgs.nixlore.dev> <82040.rc389370967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82040#discussion_r392562505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/phodav/default.nix b/pkgs/tools/networking/phodav/default.nix
> @@ -2,20 +2,21 @@
> [...]
>    mesonFlags = [
>      "-Davahi=disabled"
>      "-Dsystemd=disabled"
>      "-Dgtk_doc=disabled"
> +    "-Dudev=disabled"
>    ];
>  
>    nativeBuildInputs = [ libsoup pkgconfig meson ninja ];

@Valodim applied, thanks!
