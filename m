From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drm_info: init at 2.1.0
Date: Thu, 13 Jun 2019 00:59:43 +0000
Message-ID: <63006.rc293172308@nixpkgs.nixlore.dev>
In-Reply-To: <63006.patch.c932a4de6d56@nixpkgs.nixlore.dev>
References: <63006@nixpkgs.nixlore.dev> <63006.patch.c932a4de6d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63006#discussion_r293172308
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/drm_info/default.nix b/pkgs/development/tools/drm_info/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ libdrm json_c ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Small utility to dump info about DRM devices.";
> +    homepage = https://github.com/ascent12/drm_info;

Please quote.
