From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 18:41:57 +0000
Message-ID: <75494.rc356767896@nixpkgs.nixlore.dev>
In-Reply-To: <75494.rc356597851@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.rc356597851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356767896
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    substituteInPlace src/gtk-2.0/render-assets-dark.sh \
> +      --replace '/usr/bin/optipng' '${optipng}/bin/optipng'
> +
> +    substituteInPlace src/gtk-3.0/gtk-common/render-asset.sh \
> +      --replace '/usr/bin/inkscape' '${inkscape}/bin/inkscape'
> +
> +    substituteInPlace src/gtk-3.0/gtk-common/render-asset.sh \
> +      --replace '/usr/bin/optipng' '${optipng}/bin/optipng'

> Of course, working on it !

Oh sorry :smile:, I just wanted to ask properly because we have tendencies to just **suggest** instead stating "hey, this?
