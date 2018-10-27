From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add licenses
Date: Sat, 27 Oct 2018 22:10:56 +0000
Message-ID: <49265.rc228727993@nixpkgs.nixlore.dev>
In-Reply-To: <49265.patch.873b4ed6264e@nixpkgs.nixlore.dev>
References: <49265@nixpkgs.nixlore.dev> <49265.patch.873b4ed6264e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49265#discussion_r228727993
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/taglib-sharp/default.nix b/pkgs/development/libraries/taglib-sharp/default.nix
> @@ -21,6 +20,8 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "Library for reading and writing metadata in media files";
> +    homepage = https://github.com/mono/taglib-sharp;
>      platforms = platforms.linux;
> +    license = licenses.lgpl2;

`lgpl21` according to the repo and headers of source files
