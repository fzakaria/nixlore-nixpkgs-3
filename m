From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] jasper: mark as vulnerable
Date: Wed, 20 Nov 2019 19:05:25 +0000
Message-ID: <73586.rc348691027@nixpkgs.nixlore.dev>
In-Reply-To: <73586.rc348224672@nixpkgs.nixlore.dev>
References: <73586@nixpkgs.nixlore.dev> <73586.rc348224672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73586#discussion_r348691027
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grib-api/default.nix b/pkgs/development/libraries/grib-api/default.nix
> @@ -11,6 +11,13 @@ stdenv.mkDerivation rec{
>      sha256 = "0qbj12ap7yy2rl1pq629chnss2jl73wxdj1lwzv0xp87r6z5qdfl";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/g/grib-api/1.28.0-2/debian/patches/openjpeg2.patch";

Done
