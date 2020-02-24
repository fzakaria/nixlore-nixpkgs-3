From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Mon, 24 Feb 2020 13:16:47 +0000
Message-ID: <79876.rc383258289@nixpkgs.nixlore.dev>
In-Reply-To: <79876.rc382996418@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.rc382996418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r383258289
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawing/default.nix b/pkgs/applications/graphics/drawing/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    ninja
> +    pkgconfig
> +    wrapGAppsHook
> +    glib
> +    gettext
> +  ];
> +
> +  buildInputs = [

done
