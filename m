From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmolcas: init at 20180529
Date: Thu, 02 Aug 2018 07:23:58 +0000
Message-ID: <44325.rc207124460@nixpkgs.nixlore.dev>
In-Reply-To: <44325.patch.b908b7d68d17@nixpkgs.nixlore.dev>
References: <44325@nixpkgs.nixlore.dev> <44325.patch.b908b7d68d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44325#discussion_r207124460
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/globalarrays/default.nix b/pkgs/development/libraries/globalarrays/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, openblas, gfortran, openssh, openmpi
> +} :
> +
> +let
> +  version = "5.7";
> +
> +in stdenv.mkDerivation {
> +  name = "ga-${version}";

should rather be called `globalarrays` to avoid confusion
