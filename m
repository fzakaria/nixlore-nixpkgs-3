From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 11:45:04 +0000
Message-ID: <42325.rc197102979@nixpkgs.nixlore.dev>
In-Reply-To: <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197102979
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-latex/default.nix b/pkgs/applications/editors/gnome-latex/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    libtool
> +    wrapGAppsHook
> +    pkgconfig
> +    intltool
> +  ];
> +
> +  buildInputs = [
> +    vala

The following should go to `nativeBuildInputs`: vala, appstream-glib, gobjectIntrospection, gnome2.gtkdoc, gnome3.yelp-tools, itstool
