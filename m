From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 20:01:59 +0000
Message-ID: <33270.rc159162531@nixpkgs.nixlore.dev>
In-Reply-To: <33270.rc159158990@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.rc159158990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159162531
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/template-glib/default.nix b/pkgs/desktops/gnome-3/misc/template-glib/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  name = "template-glib-${version}";
> +
> +  buildInputs = [ meson ninja pkgconfig glib ];
> +  nativeBuildInputs = [ gettext glib gobjectIntrospection flex bison vala ];
> +  src = fetchgit {
> +    url = https://gitlab.gnome.org/GNOME/template-glib.git;

Done.
