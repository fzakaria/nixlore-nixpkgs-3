From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move some gnome libs to toplevel
Date: Wed, 26 Dec 2018 00:06:47 +0000
Message-ID: <52879.rc243927121@nixpkgs.nixlore.dev>
In-Reply-To: <52879.patch.51088d7d96cb@nixpkgs.nixlore.dev>
References: <52879@nixpkgs.nixlore.dev> <52879.patch.51088d7d96cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52879#discussion_r243927121
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pmenu/default.nix b/pkgs/applications/misc/pmenu/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ python2Packages.wrapPython ];
>  
> -  buildInputs = [ python2Packages.pygtk gnome3.gnome-menus ];
> +  buildInputs = [ python2Packages.pygtk ];

`gnome-menus`
