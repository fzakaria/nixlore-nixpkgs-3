From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-keysign: init at 1.0.1
Date: Wed, 13 Mar 2019 22:22:23 +0000
Message-ID: <57000.rc265355091@nixpkgs.nixlore.dev>
In-Reply-To: <57000.rc263218230@nixpkgs.nixlore.dev>
References: <57000@nixpkgs.nixlore.dev> <57000.rc263218230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57000#discussion_r265355091
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnome-keysign/default.nix b/pkgs/tools/security/gnome-keysign/default.nix
> @@ -0,0 +1,60 @@
> +{ stdenv, fetchFromGitLab, python3, wrapGAppsHook
> +, gobject-introspection, gpgme
> +, gtk3, glib, gnome3, gst_all_1 }:
> +
> +let
> +  # TODO: try to use multiple outputs
> +  python-gpg = gpgme.override {

Thanks.
