From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempita: fix broken repo
Date: Tue, 19 May 2020 03:13:24 +0000
Message-ID: <79209.rc427005330@nixpkgs.nixlore.dev>
In-Reply-To: <79209.rc376756277@nixpkgs.nixlore.dev>
References: <79209@nixpkgs.nixlore.dev> <79209.rc376756277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79209#discussion_r427005330
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempita/default.nix b/pkgs/development/python-modules/tempita/default.nix
> @@ -1,20 +1,18 @@
> [...]
>    pname = "tempita";
>  
> -  src = fetchFromGitHub {
> -    owner = "gjhiggins";
> -    repo = "tempita";
> -    rev = "47414a7c6e46a9a9afe78f0bce2ea299fa84d10";
> -    sha256 = "0f33jjjs5rvp7ar2j6ggyfykcrsrn04jaqcq71qfvycf6b7nw3rn";
> +  src = fetchurl {

> Will do it tomorrow, thanks.

Tomorrow was long ago. @jpgu-epam tempita is still broken on master, is there any chance you could reach to it?
