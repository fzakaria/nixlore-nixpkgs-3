From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-tour: init at 0.0.1
Date: Mon, 24 Feb 2020 13:14:26 +0000
Message-ID: <80323.rc383257226@nixpkgs.nixlore.dev>
In-Reply-To: <80323.patch.50ad33cd0208@nixpkgs.nixlore.dev>
References: <80323@nixpkgs.nixlore.dev> <80323.patch.50ad33cd0208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80323#discussion_r383257226
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-tour/default.nix b/pkgs/desktops/gnome-3/core/gnome-tour/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  };
> +
> +  cargoSha256 = "1gh2xvaq7v0zh375f98pbhjx65b07km47n2g5lplrxvznaw03c2a";
> +
> +  mesonFlags = [
> +    "-Ddistro_name=NixOS"
> +    "-Ddistro_icon_name=nix-snowflake"
> +    "-Ddistro_version=20.03"

I wish I could get this value from nixos
