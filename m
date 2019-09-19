From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Thu, 19 Sep 2019 21:19:42 +0000
Message-ID: <68608.rc326388516@nixpkgs.nixlore.dev>
In-Reply-To: <68608.rc326386504@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev> <68608.rc326386504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r326388516
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-initial-setup/default.nix b/pkgs/desktops/gnome-3/core/gnome-initial-setup/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  mesonFlags = [
> +    "-Dregion-page=true"
> +    "-Dcheese=disabled"
> +    "-Dsoftware-sources=disabled"
> +    "-Dibus=disabled"
> +    # Disable pages not right for NixOS
> +    # For example user accounts should be preconfigured

I wasn't sure if it was smart enough to ignore comments. Will check.
