From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mate.mate-themes: 3.22.20 -> 3.22.21
Date: Mon, 24 Feb 2020 11:25:37 +0000
Message-ID: <80925.rc383211701@nixpkgs.nixlore.dev>
In-Reply-To: <80925.rc383123296@nixpkgs.nixlore.dev>
References: <80925@nixpkgs.nixlore.dev> <80925.rc383123296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80925#discussion_r383211701
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-themes/default.nix b/pkgs/desktops/mate/mate-themes/default.nix
> @@ -1,18 +1,18 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://pub.mate-desktop.org/releases/themes/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "0c3dhf8p9nc2maky4g9xr04iil9wwbdkmhpzynlc6lfg4ksqq2bx";
> +    sha256 = "051g2vq817g84yrqzf7hjcqr4xrghnw1rprjd6jf5mhhzmwcas6n";
>    };
>  
>    nativeBuildInputs = [ pkgconfig intltool gtk3 ];

Done.
