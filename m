From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.46.3 -> 1.46.5
Date: Fri, 18 Dec 2026 20:12:51 +0000
Message-ID: <603978.rc4982745623@nixpkgs.nixlore.dev>
In-Reply-To: <603978.patch.5c341d8faa25@nixpkgs.nixlore.dev>
References: <603978@nixpkgs.nixlore.dev> <603978.patch.5c341d8faa25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603978#discussion_r4982745623
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -272,7 +272,7 @@ in
>  
>        # https://www.mediawiki.org/wiki/Compatibility#PHP
>        phpPackage = mkPackageOption pkgs "php" { } // {
> -        default = pkgs.php83.buildEnv {
> +        default = pkgs.php84.buildEnv {

Why is this changed in this PR?
