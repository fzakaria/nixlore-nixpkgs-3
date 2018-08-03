From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: All configureFlags are lists
Date: Fri, 03 Aug 2018 20:04:21 +0000
Message-ID: <44423.rc207653170@nixpkgs.nixlore.dev>
In-Reply-To: <44423.patch.e8a291ff61c1@nixpkgs.nixlore.dev>
References: <44423@nixpkgs.nixlore.dev> <44423.patch.e8a291ff61c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44423#discussion_r207653170
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gobby/default.nix b/pkgs/applications/editors/gobby/default.nix
> @@ -19,8 +19,7 @@ in stdenv.mkDerivation rec {
>    buildInputs = [ gtkmm2 gsasl gtksourceview libxmlxx libinf intltool ]
>      ++ stdenv.lib.optional gnomeSupport gnome_vfs;
>    
> -  configureFlags = ''
> -  '';
> +  configureFlags = [];

Yes I suppose so.
