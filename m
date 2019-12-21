From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csfml: 2.4 -> 2.5
Date: Sat, 21 Dec 2019 18:16:45 +0000
Message-ID: <76114.rc360661399@nixpkgs.nixlore.dev>
In-Reply-To: <76114.rc360626389@nixpkgs.nixlore.dev>
References: <76114@nixpkgs.nixlore.dev> <76114.rc360626389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76114#discussion_r360661399
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchFromGitHub, cmake, sfml }:
>  
>  let
> -  version = "2.4";
> +  version = "2.5";

oh you are right, I mistook it with SFML. Sorry for the noise
