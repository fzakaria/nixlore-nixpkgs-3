From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 09:26:41 +0000
Message-ID: <82939.rc399133603@nixpkgs.nixlore.dev>
In-Reply-To: <82939.patch.9bd261213ba5@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.patch.9bd261213ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399133603
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bctoolbox/default.nix b/pkgs/development/libraries/bctoolbox/default.nix
> @@ -1,27 +1,30 @@
> [...]
>    buildInputs = [ mbedtls ];
>  
> -  src = fetchFromGitHub {
> -    owner = "BelledonneCommunications";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "1cxx243wyzkd4xnvpyqf97n0rjhfckpvw1vhwnbwshq3q6fra909";
> +  src = fetchurl {

use fetchFromGitLab
