From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: platforms.gnu -> gnu ++ linux, allow using musl
Date: Tue, 01 May 2018 00:33:57 +0000
Message-ID: <39773.rc185146384@nixpkgs.nixlore.dev>
In-Reply-To: <39773.rc185143821@nixpkgs.nixlore.dev>
References: <39773@nixpkgs.nixlore.dev> <39773.rc185143821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39773#discussion_r185146384
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
> @@ -48,6 +48,6 @@ stdenv.mkDerivation rec {
>      license = stdenv.lib.licenses.gpl3Plus;
>  
>      maintainers = [ ];
> -    platforms = stdenv.lib.platforms.gnu;
> +    platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.linux;

Thanks for reviewing! Okay, I'll address this shortly.  Hooray for working on more platforms!  :+1:
