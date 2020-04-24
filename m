From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 20.03 mutter backports
Date: Fri, 24 Apr 2020 22:56:57 +0000
Message-ID: <85966.rc414907226@nixpkgs.nixlore.dev>
In-Reply-To: <85966.rc414905117@nixpkgs.nixlore.dev>
References: <85966@nixpkgs.nixlore.dev> <85966.rc414905117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85966#discussion_r414907226
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/default.nix b/pkgs/desktops/gnome-3/core/mutter/default.nix
> @@ -111,6 +111,13 @@ stdenv.mkDerivation rec {
>        sha256 = "0imy2j8af9477jliwdq4jc40yw1cifsjjf196gnmwxr9rkj0hbrd";
>      })
>  
> +    # gnome-3-34 2020-04-24
> +    # also fixes https://mail.gnome.org/archives/distributor-list/2020-April/msg00001.html

comment removed
