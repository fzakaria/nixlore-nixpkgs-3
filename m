From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Sat, 28 Mar 2020 09:40:26 +0000
Message-ID: <82939.rc399642200@nixpkgs.nixlore.dev>
In-Reply-To: <82939.rc399134006@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.rc399134006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399642200
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lime/default.nix b/pkgs/development/libraries/lime/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, cmake, fetchurl, bctoolbox, soci, belle-sip, sqlite }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lime";
> +  version = "4.3.1";
> +
> +  src = fetchurl {

Done.
