From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightyear: init at 9420f9e
Date: Tue, 27 Sep 2016 06:41:54 +0000
Message-ID: <19003.rc80628263@nixpkgs.nixlore.dev>
In-Reply-To: <19003.patch.0b532b7d2a13@nixpkgs.nixlore.dev>
References: <19003@nixpkgs.nixlore.dev> <19003.patch.0b532b7d2a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19003#discussion_r80628263
X-GitHub-Login: rasendubi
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

Please, include commit date into the name.
