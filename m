From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] init: Pebble sdk at 4.5
Date: Sun, 18 Feb 2018 08:59:48 +0000
Message-ID: <35083.rc168944135@nixpkgs.nixlore.dev>
In-Reply-To: <35083.patch.42b1577435a5@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev> <35083.patch.42b1577435a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083#discussion_r168944135
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5897,6 +5897,23 @@ in {
> [...]
> +
> +    # Tries and fails to pull in pytest-mock
> +    doCheck = false;
> +
> +    meta = with pkgs.stdenv.lib; {
> +      homepage = https://github.com/coleifer/peewee;
> +      license = licenses.mit;
> +      description = "a small, expressive orm";

Capitalize first letter
