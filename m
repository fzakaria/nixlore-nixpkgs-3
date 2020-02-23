From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Gnome updates staging
Date: Sun, 23 Feb 2020 00:35:11 +0000
Message-ID: <80594.rc382952863@nixpkgs.nixlore.dev>
In-Reply-To: <80594.rc382951915@nixpkgs.nixlore.dev>
References: <80594@nixpkgs.nixlore.dev> <80594.rc382951915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80594#discussion_r382952863
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/split-dev-programs.patch b/pkgs/development/libraries/glib/split-dev-programs.patch
> @@ -12,15 +12,15 @@ index 121e9e6bb..b76fa0188 100644
> [...]
> -@@ -830,14 +830,15 @@ pkg.generate(libgio,
> +@@ -831,14 +831,15 @@ pkg.generate(libgio,
>     variables : ['datadir=' + join_paths('${prefix}', get_option('datadir')),
>                  'schemasdir=' + join_paths('${datadir}', schemas_subdir),
>                  'bindir=' + join_paths('${prefix}', get_option('bindir')),
>  +               'devbindir=' + get_option('devbindir'),
> -                'giomoduledir=' + giomodulesdir,
> +                'giomoduledir=' + pkgconfig_giomodulesdir,

Thanks for checking, I come across the same to be sure :heart_decoration:
