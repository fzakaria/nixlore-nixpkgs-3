From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 19:30:24 +0000
Message-ID: <66392.rc315374635@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315373391@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315373391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315374635
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +    environment.variables.QT_QPA_PLATFORMTHEME = cfg.platformTheme;
> +
> +    environment.variables.QT_STYLE_OVERRIDE = cfg.style;
> +
> +    environment.systemPackages = [
> +      platformThemePackage
> +      stylePackage

Yes, I believe it's completely compulsory for function.
