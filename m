From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-fillets-ng: install desktop file
Date: Wed, 25 Nov 2020 01:23:49 +0000
Message-ID: <86912.rc530048101@nixpkgs.nixlore.dev>
In-Reply-To: <86912.rc420844383@nixpkgs.nixlore.dev>
References: <86912@nixpkgs.nixlore.dev> <86912.rc420844383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86912#discussion_r530048101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fish-fillets-ng/default.nix b/pkgs/games/fish-fillets-ng/default.nix
> @@ -13,8 +13,72 @@ stdenv.mkDerivation rec {
> [...]
> +    Categories=Game;LogicGame;
> +    Keywords=sokoban;puzzle;
> +    Keywords[bg]=сокобан;ребус;
> +    EOF
> +
> +    # Install game icon
> +    mkdir -p $out/share/pixmaps
> +    cat > $out/share/pixmaps/fish-fillets-ng.xpm <<'EOF'

IIRC there is a function for this which should be used.
