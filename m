From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lambda-mod-zsh-theme: 2015-12-15 -> 2017-04-05
Date: Fri, 05 May 2017 08:13:25 +0000
Message-ID: <25492.rc114948722@nixpkgs.nixlore.dev>
In-Reply-To: <25492.patch.ca5c1951b53b@nixpkgs.nixlore.dev>
References: <25492@nixpkgs.nixlore.dev> <25492.patch.ca5c1951b53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25492#discussion_r114948722
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/lambda-mod-zsh-theme/default.nix b/pkgs/shells/lambda-mod-zsh-theme/default.nix
> @@ -2,15 +2,15 @@
>  
>  let
>    repo = "lambda-mod-zsh-theme";
> -  rev = "eceee68cf46bba9f7f42887c2128b48e8861e31b";
> +  rev = "c6445c79cbc73b85cc18871c216fb28ddc8b3d96";
>  in stdenv.mkDerivation {
>    name = "${repo}-${rev}";

I would like to see rather our `lambda-mod-zsh-theme-unstable-year-month-day` notation rather then commit hashes as version number.
