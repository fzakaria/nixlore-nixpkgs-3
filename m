From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: 1.4.5 -> 1.5.1
Date: Thu, 13 Sep 2018 20:09:33 +0000
Message-ID: <46590.rc217517452@nixpkgs.nixlore.dev>
In-Reply-To: <46590.rc217324817@nixpkgs.nixlore.dev>
References: <46590@nixpkgs.nixlore.dev> <46590.rc217324817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46590#discussion_r217517452
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/glava/default.nix b/pkgs/applications/misc/glava/default.nix
> @@ -43,12 +33,12 @@ let
> [...]
>    stdenv.mkDerivation rec {
>      name = "glava-${version}";
> +    version = "1.5.1";
>  
> -    src = fetchFromGitHub {
> -      owner = "wacossusca34";
> -      repo = "glava";
> +    src = fetchgit {

I didn't seem to get the glad submodule when I used fetchFromGithub, since the current revision in the repository works now.
