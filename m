From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdirstat: 1.5.90 -> 1.6
Date: Tue, 06 Aug 2019 06:50:59 +0000
Message-ID: <66142.rc310904460@nixpkgs.nixlore.dev>
In-Reply-To: <66142.rc310902922@nixpkgs.nixlore.dev>
References: <66142@nixpkgs.nixlore.dev> <66142.rc310902922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66142#discussion_r310904460
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qdirstat/default.nix b/pkgs/applications/misc/qdirstat/default.nix
> @@ -3,15 +3,15 @@
>  , makeWrapper, perlPackages }:
>  
>  let
> -  version = "1.5.90";
> +  version = "1.6";
>  in stdenv.mkDerivation rec {
>    name = "qdirstat-${version}";

might need to use qt5.mkDerivation instead as other packages ?
