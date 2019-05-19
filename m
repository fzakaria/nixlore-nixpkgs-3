From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare: init at 1.10
Date: Sun, 19 May 2019 20:54:13 +0000
Message-ID: <61706.rc285397304@nixpkgs.nixlore.dev>
In-Reply-To: <61706.patch.784812cc5c2f@nixpkgs.nixlore.dev>
References: <61706@nixpkgs.nixlore.dev> <61706.patch.784812cc5c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61706#discussion_r285397304
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/flare/game.nix b/pkgs/games/flare/game.nix
> @@ -0,0 +1,23 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "flare-game";
> +  version = "1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "flareteam";
> +    repo = pname;
> +    rev = "7b08beb1a49b74c6b1457c2d0801a297b2ae23af";

has tags https://github.com/flareteam/flare-game/releases/tag/v1.10
