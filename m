From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Tue, 27 Nov 2018 14:47:34 +0000
Message-ID: <51110.rc236694540@nixpkgs.nixlore.dev>
In-Reply-To: <51110.rc236649687@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev> <51110.rc236649687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#discussion_r236694540
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchurl, makeWrapper, jre, gnused }:
> + stdenv.mkDerivation rec {
> +  name = "mill-${version}";
> +  version = "0.3.5";
> +    src = fetchurl {

Yes.. I agree about binaries :-) I think creating a build using scalac would be quite some work though. I'll wait to see. Thank you very much for helping me out so far! :-)
