From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightyear: init at 9420f9e
Date: Tue, 27 Sep 2016 17:54:18 +0000
Message-ID: <19003.rc80754556@nixpkgs.nixlore.dev>
In-Reply-To: <19003.rc80641262@nixpkgs.nixlore.dev>
References: <19003@nixpkgs.nixlore.dev> <19003.rc80641262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19003#discussion_r80754556
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/lightyear.nix b/pkgs/development/idris-modules/lightyear.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [ prelude base effects ];
> +
> +  meta = {
> +    description = "Parser combinators for Idris";
> +    homepage = https://github.com/ziman/lightyear;
> +    license = lib.licenses.bsd2;
> +    inherit (idris.meta) platforms;

Done!
