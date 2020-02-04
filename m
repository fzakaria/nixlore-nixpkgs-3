From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecos: 2.0.6 -> 2.0.7
Date: Tue, 04 Feb 2020 07:52:52 +0000
Message-ID: <79187.rc374517462@nixpkgs.nixlore.dev>
In-Reply-To: <79187.rc374470145@nixpkgs.nixlore.dev>
References: <79187@nixpkgs.nixlore.dev> <79187.rc374470145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79187#discussion_r374517462
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/ecos/default.nix b/pkgs/development/libraries/science/math/ecos/default.nix
> @@ -29,9 +29,10 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "A lightweight conic solver for second-order cone programming";
> -    homepage = https://www.embotech.com/ECOS;
> +    homepage = "https://www.embotech.com/ECOS";
> +    downloadPage = "https://github.com/embotech/ecos";

commonly? no, but it is a supported attribute, however, for github, you usually link to the releases page as that's where you would go to download a given version
```suggestion
    downloadPage = "https://github.com/embotech/ecos/releases";
```
