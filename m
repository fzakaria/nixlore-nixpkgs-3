From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightyear: init at 9420f9e
Date: Tue, 27 Sep 2016 17:58:11 +0000
Message-ID: <19003.rc80755469@nixpkgs.nixlore.dev>
In-Reply-To: <19003.rc80628263@nixpkgs.nixlore.dev>
References: <19003@nixpkgs.nixlore.dev> <19003.rc80628263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19003#discussion_r80755469
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/lightyear.nix b/pkgs/development/idris-modules/lightyear.nix
> @@ -0,0 +1,28 @@
> [...]
> +, base
> +, effects
> +, lib
> +, idris
> +}:
> +
> +build-idris-package {
> +  name = "lightyear";

To improve comparability of versions, they should be date of the commit as "yyyy-mm-dd" if they are not an official release.
