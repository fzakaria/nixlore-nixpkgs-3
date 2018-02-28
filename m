From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stfl: 0.22 -> 0.24
Date: Wed, 28 Feb 2018 20:48:40 +0000
Message-ID: <36035.rc171380498@nixpkgs.nixlore.dev>
In-Reply-To: <36035.patch.ac872ade39f3@nixpkgs.nixlore.dev>
References: <36035@nixpkgs.nixlore.dev> <36035.patch.ac872ade39f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36035#discussion_r171380498
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stfl/default.nix b/pkgs/development/libraries/stfl/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>      DESTDIR=$out prefix=\"\" make install
>  
>      # some programs rely on libstfl.so.0 to be present, so link it
> -    ln -s $out/lib/libstfl.so.0.22 $out/lib/libstfl.so.0
> +    ln -s $out/lib/libstfl.so.0.24 $out/lib/libstfl.so.0

was this a manual fix or...?
