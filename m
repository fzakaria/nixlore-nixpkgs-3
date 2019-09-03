From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Tue, 03 Sep 2019 03:16:53 +0000
Message-ID: <43150.rc320078628@nixpkgs.nixlore.dev>
In-Reply-To: <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev> <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#discussion_r320078628
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -0,0 +1,211 @@
> [...]
> +      <package>gobject-introspection</package> setup hook populates
> +      <envar>GI_TYPELIB_PATH</envar> variable with
> +      <filename>lib/girepository-1.0</filename> directories of dependencies,
> +      which is then added to wrapper by <package>wrapGAppsHook</package>. It
> +      also adds <filename>share</filename> directories of dependencies to
> +      <envar>XDG_DATA_DIRS</envar>, which is intended to promote GIR files but
> +      it also
> +      <link xlink:href="https://github.com/NixOS/nixpkgs/issues/32790">pollutes

Still not sure how serious this is.
