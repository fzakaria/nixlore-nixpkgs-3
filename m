From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bamf: 0.5.3 -> 2018-02-07, fix build
Date: Tue, 30 Oct 2018 16:55:47 +0000
Message-ID: <49468.rc229394648@nixpkgs.nixlore.dev>
In-Reply-To: <49468.rc229391045@nixpkgs.nixlore.dev>
References: <49468@nixpkgs.nixlore.dev> <49468.rc229391045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49468#discussion_r229394648
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bamf/default.nix b/pkgs/development/libraries/bamf/default.nix
> @@ -1,54 +1,66 @@
> [...]
>  
>    nativeBuildInputs = [
> -    pkgconfig
> -    gtk-doc
> +    autoconf
> +    automake
> +    docbook_xsl
> +    gnome3.gnome-common

Yeah I should probably do that for them eventually.
