From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpgtk: init at 5.7.4
Date: Fri, 12 Oct 2018 14:56:48 +0000
Message-ID: <48270.rc224813881@nixpkgs.nixlore.dev>
In-Reply-To: <48270.patch.5d53675c2fa5@nixpkgs.nixlore.dev>
References: <48270@nixpkgs.nixlore.dev> <48270.patch.5d53675c2fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48270#discussion_r224813881
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  preBuild = ''
> +      export HOME=$(pwd)
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Template based wallpaper/colorscheme generator and manager";
> +    longDescription = ''
> +     In short, wpgtk is a colorscheme/wallpaper manager with a template system attached which let's you create templates from any textfile and will replace keywords on it on the fly, allowing for great styling and theming possibilities.

`s/let's/lets` – You want to use 3rd person form of the verb “let”, not the contraction of “let us”.
