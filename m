From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman : 5.5.2 -> 5.5.3
Date: Tue, 20 Feb 2018 22:30:50 +0000
Message-ID: <35201.rc169481935@nixpkgs.nixlore.dev>
In-Reply-To: <35201.rc169230611@nixpkgs.nixlore.dev>
References: <35201@nixpkgs.nixlore.dev> <35201.rc169230611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35201#discussion_r169481935
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -16,10 +16,15 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ":";   # nothing to build
>  
> +  icon = fetchurl {
> +    url = "https://www.getpostman.com/img-rebrand/logo.png";

or upload it somewhere like archive.org
