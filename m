From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libagar: init at 1.5
Date: Mon, 19 Sep 2016 00:28:26 +0000
Message-ID: <18070.rc79319097@nixpkgs.nixlore.dev>
In-Reply-To: <18070.patch.afa4138a606d@nixpkgs.nixlore.dev>
References: <18070@nixpkgs.nixlore.dev> <18070.patch.afa4138a606d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18070#discussion_r79319097
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libagar/default.nix b/pkgs/development/libraries/libagar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig libtool gettext ];
> +  buildInputs = [
> +    bsdbuild perl xlibsWrapper libXinerama SDL mesa  mysql.client mandoc
> +    freetype.dev libpng libjpeg.dev fontconfig portaudio libsndfile
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A cross-platform GUI toolkit.";

No dot at the end of description
