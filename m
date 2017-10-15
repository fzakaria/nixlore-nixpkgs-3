From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: init at 0.1.1
Date: Sun, 15 Oct 2017 17:20:18 +0000
Message-ID: <30409.rc144725585@nixpkgs.nixlore.dev>
In-Reply-To: <30409.patch.339d2e800699@nixpkgs.nixlore.dev>
References: <30409@nixpkgs.nixlore.dev> <30409.patch.339d2e800699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30409#discussion_r144725585
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      -DDOWNLOAD_TITLE_SEQUENCES=OFF \
> +      -DCMAKE_INSTALL_PREFIX=$out \
> +      ..
> +  '';
> +
> +  buildPhase = "make all g2";
> +
> +  installPhase = "make install";

this is the default.
