From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openfst: init at 1.6.3
Date: Tue, 22 Aug 2017 01:27:07 +0000
Message-ID: <28430.rc134366677@nixpkgs.nixlore.dev>
In-Reply-To: <28430.patch.58ee808614c0@nixpkgs.nixlore.dev>
References: <28430@nixpkgs.nixlore.dev> <28430.patch.58ee808614c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28430#discussion_r134366677
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openfst/default.nix b/pkgs/development/libraries/openfst/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  pname = "openfst";
> +  version = "1.6.3";
> +
> +  src =fetchurl {

One extra space after the = please. :)
