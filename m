From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop-portal: add python3
Date: Tue, 18 Sep 2018 18:42:41 +0000
Message-ID: <46849.rc218549620@nixpkgs.nixlore.dev>
In-Reply-To: <46849.rc218548889@nixpkgs.nixlore.dev>
References: <46849@nixpkgs.nixlore.dev> <46849.rc218548889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46849#discussion_r218549620
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lollypop-portal/default.nix b/pkgs/misc/lollypop-portal/default.nix
> @@ -19,42 +22,40 @@ stdenv.mkDerivation rec {
> [...]
>      )
>    '';
>  
>    meta = with stdenv.lib; {
>      description = "DBus Service for Lollypop";
> -    homepage = https://gitlab.gnome.org/gnumdk/lollypop-portal;
> -    license = licenses.gpl3Plus;
> +    homepage    = https://gitlab.gnome.org/gnumdk/lollypop-portal;

Hah, not going to argue this again.
