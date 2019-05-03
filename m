From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microsoft_gsl: 2017-02-13 -> 2.0.0
Date: Fri, 03 May 2019 19:25:30 +0000
Message-ID: <60884.rc280900197@nixpkgs.nixlore.dev>
In-Reply-To: <60884.rc280892885@nixpkgs.nixlore.dev>
References: <60884@nixpkgs.nixlore.dev> <60884.rc280892885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60884#discussion_r280900197
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/microsoft_gsl/default.nix b/pkgs/development/libraries/microsoft_gsl/default.nix
> @@ -1,23 +1,23 @@
> [...]
>    nativeBuild = stdenv.hostPlatform == stdenv.buildPlatform;
>  in
>  stdenv.mkDerivation rec {
>    name = "microsoft_gsl-${version}";
> -  version = "2017-02-13";
> +  version = "2.0.0";
>  
>    src = fetchgit {

Good catch!
