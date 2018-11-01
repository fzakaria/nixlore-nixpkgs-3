From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpgtk: init at 5.7.4
Date: Thu, 01 Nov 2018 18:22:19 +0000
Message-ID: <48270.rc230146731@nixpkgs.nixlore.dev>
In-Reply-To: <48270.rc224819924@nixpkgs.nixlore.dev>
References: <48270@nixpkgs.nixlore.dev> <48270.rc224819924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48270#discussion_r230146731
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  propagatedBuildInputs = [
> +    wrapGAppsHook
> +    gtk3
> +    gobjectIntrospection
> +    gnome3.adwaita-icon-theme
> +    pythonEnv
> +    pywal
> +    feh

Grepping the source code, `feh` is not even used.
