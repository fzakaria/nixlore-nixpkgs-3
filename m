From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: Remove --menu from wrapper
Date: Thu, 13 Dec 2018 15:05:27 +0000
Message-ID: <51935.rc241433628@nixpkgs.nixlore.dev>
In-Reply-To: <51935.patch.b33fc4e61806@nixpkgs.nixlore.dev>
References: <51935@nixpkgs.nixlore.dev> <51935.patch.b33fc4e61806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51935#discussion_r241433628
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/wrapper.nix b/pkgs/misc/emulators/retroarch/wrapper.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation {
>  
>      makeWrapper ${retroarch}/bin/retroarch $out/bin/retroarch \
>        --suffix-each LD_LIBRARY_PATH ':' "$cores" \
> -      --add-flags "-L $out/lib/ --menu" \
> +      --add-flags "-L $out/lib/" \

cc @edwtjo
