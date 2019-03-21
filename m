From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] la-capitaine-icon-theme: init at 0.6.1
Date: Thu, 21 Mar 2019 18:10:17 +0000
Message-ID: <58064.rc267892121@nixpkgs.nixlore.dev>
In-Reply-To: <58064.patch.1cce9969fe97@nixpkgs.nixlore.dev>
References: <58064@nixpkgs.nixlore.dev> <58064.patch.1cce9969fe97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58064#discussion_r267892121
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  installPhase = ''
> +     mkdir -p $out/share/icons/la-capitaine-icon-theme
> +     mv ./* $out/share/icons/la-capitaine-icon-theme
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "La Capitaine is an icon pack designed to integrate with most desktop environments. The set of icons takes inspiration from the latest iterations of macOS and Google's Material Design.";

This should be short and descriptive and not include the package name.
No periods at the end either.
