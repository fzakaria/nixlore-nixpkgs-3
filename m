From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keeperrl: init at 2019-10-21
Date: Sun, 27 Oct 2019 23:16:34 +0000
Message-ID: <72051.rc339370251@nixpkgs.nixlore.dev>
In-Reply-To: <72051.patch.df339586450c@nixpkgs.nixlore.dev>
References: <72051@nixpkgs.nixlore.dev> <72051.patch.df339586450c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72051#discussion_r339370251
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "keeperrl";
> +  version = "2019-10-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "miki151";
> +    repo = "keeperrl";
> +    rev = "74b89ea";

Use the full revision, not a shorthand form, because shorthand forms can become ambiguous
