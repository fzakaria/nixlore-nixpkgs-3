From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 27 Aug 2019 23:47:39 +0000
Message-ID: <67576.rc318341922@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r318341922
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/4.0.nix b/pkgs/development/libraries/gegl/4.0.nix
> @@ -1,31 +1,104 @@
> [...]
> -    libraw libwebp gexiv2
> +    libpng
> +    cairo
> +    libjpeg
> +    librsvg
> +    lensfun
> +    libspiro
> +    netsurf.libnsgif

This doesn't build on darwin. It also seems to be a subproject if it's not found.
