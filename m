From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 20.03 mutter backports
Date: Fri, 24 Apr 2020 22:50:35 +0000
Message-ID: <85966.rc414905117@nixpkgs.nixlore.dev>
In-Reply-To: <85966.patch.27cfddc8cf88@nixpkgs.nixlore.dev>
References: <85966@nixpkgs.nixlore.dev> <85966.patch.27cfddc8cf88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85966#discussion_r414905117
X-GitHub-Login: jtojnar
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

This has already been fixed in 3.34.2:

https://gitlab.gnome.org/GNOME/mutter/-/commit/f4574ea36f0b2babe21b3ac1ea3c801ca32bc543
