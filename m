From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 09:27:21 +0000
Message-ID: <82939.rc399134006@nixpkgs.nixlore.dev>
In-Reply-To: <82939.patch.dcf2f1186aa7@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.patch.dcf2f1186aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399134006
X-GitHub-Login: Mic92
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

use fetchFromGitLab
