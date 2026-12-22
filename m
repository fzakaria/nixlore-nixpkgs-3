From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcanist: 0-unstable-2026-07-19 -> 2026.27, add fgaz to maintainers
Date: Tue, 22 Dec 2026 09:12:16 +0000
Message-ID: <605591.rc5014542897@nixpkgs.nixlore.dev>
In-Reply-To: <605591.rc5007118565@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev> <605591.rc5007118565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591#discussion_r5014542897
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
> @@ -27,17 +26,16 @@ let
> [...]
>    # (archived) phacility/arcanist.
> -  src = fetchFromGitHub {
> -    owner = "phorgeit";
> -    repo = "arcanist";
> -    rev = "b084cd508f587aaa2ed6fef5e2cee163b4bdd259";
> -    hash = "sha256-8QxRCYF4gnuuOBO2lZm9bbfj0ApeqUobPy/MXfhH8zE=";
> +  src = fetchgit {
> +    url = "https://we.phorgee.it/source/arcanist.git";

oops, I guess I accidentally pressed something before committing. Fixed.
