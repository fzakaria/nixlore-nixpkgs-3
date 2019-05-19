From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare: init at 1.10
Date: Sun, 19 May 2019 20:46:54 +0000
Message-ID: <61706.rc285397034@nixpkgs.nixlore.dev>
In-Reply-To: <61706.patch.784812cc5c2f@nixpkgs.nixlore.dev>
References: <61706@nixpkgs.nixlore.dev> <61706.patch.784812cc5c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61706#discussion_r285397034
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/flare/engine.nix b/pkgs/games/flare/engine.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "flare-engine";
> +  version = "1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "flareteam";
> +    repo = pname;
> +    rev = "3a94603405a4ef883f14f80f110d7f977d21552c";

This repo has releases https://github.com/flareteam/flare-engine/releases/tag/v1.10.

Any reason why it doesn't use it?
