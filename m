From: "vklquevs" <vklquevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtPaint: init at 3.49.12
Date: Sun, 23 Oct 2016 14:47:25 +0000
Message-ID: <19798.rc84597499@nixpkgs.nixlore.dev>
In-Reply-To: <19798.rc84596973@nixpkgs.nixlore.dev>
References: <19798@nixpkgs.nixlore.dev> <19798.rc84596973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19798#discussion_r84597499
X-GitHub-Login: vklquevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mtpaint/default.nix b/pkgs/applications/graphics/mtpaint/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      tools. It also has several other more powerful features such as channels,
> +      layers and animation.
> +      Due to its simplicity and lack of dependencies it runs well on
> +      GNU/Linux, Windows and older PC hardware.
> +    '';
> +    homepage = "http://mtpaint.sourceforge.net/";
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = stdenv.lib.platforms.linux;

Happily!
