From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral: unstable 2019-08-30 -> 817, olm: cmake+clean
Date: Mon, 13 Jan 2020 00:52:57 +0000
Message-ID: <76767.rc365625407@nixpkgs.nixlore.dev>
In-Reply-To: <76767.patch.1e3ac8909517@nixpkgs.nixlore.dev>
References: <76767@nixpkgs.nixlore.dev> <76767.patch.1e3ac8909517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76767#discussion_r365625407
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/spectral/default.nix b/pkgs/applications/networking/instant-messengers/spectral/default.nix
> @@ -7,28 +7,26 @@
> [...]
> -in stdenv.mkDerivation {
> +in stdenv.mkDerivation rec {
>    pname = "spectral";
> -  version = "unstable-2019-08-30";
> +  version = "817";
>  
>    src = fetchgit {
>      url = "https://gitlab.com/b0/spectral.git";

update url, org is now spectral-im
