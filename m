From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meh: init at 0.3
Date: Sat, 18 Mar 2017 23:19:17 +0000
Message-ID: <24027.rc106793768@nixpkgs.nixlore.dev>
In-Reply-To: <24027.patch.78a0bdfa98f2@nixpkgs.nixlore.dev>
References: <24027@nixpkgs.nixlore.dev> <24027.patch.78a0bdfa98f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24027#discussion_r106793768
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meh/default.nix b/pkgs/applications/graphics/meh/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    make PREFIX=$out install
> +  '';
> +
> +  outputs = [ "out" "doc" ];
> +
> +  buildInputs = [ libXext libX11 libjpeg libpng giflib];

Inconsistent whitespace.
