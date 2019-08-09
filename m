From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxr-loader: init at 1.0.1
Date: Fri, 09 Aug 2019 15:33:31 +0000
Message-ID: <66358.rc312535561@nixpkgs.nixlore.dev>
In-Reply-To: <66358.rc312433841@nixpkgs.nixlore.dev>
References: <66358@nixpkgs.nixlore.dev> <66358.rc312433841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66358#discussion_r312535561
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openxr-loader/default.nix b/pkgs/development/libraries/openxr-loader/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, cmake, python3, libX11, libXxf86vm, libXrandr }:
> +
> +stdenv.mkDerivation rec {
> +  name = "openxr-loader-${version}";

Didn't know we had that for `mkDerivation`, nice!
