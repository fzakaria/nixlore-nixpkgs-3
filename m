From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdeflate: 1.3 -> 1.5
Date: Sun, 12 Jan 2020 03:35:34 +0000
Message-ID: <77128.rc365555348@nixpkgs.nixlore.dev>
In-Reply-To: <77128.patch.2170b1eac542@nixpkgs.nixlore.dev>
References: <77128@nixpkgs.nixlore.dev> <77128.patch.2170b1eac542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77128#discussion_r365555348
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeflate/default.nix b/pkgs/development/libraries/libdeflate/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>      description = "Fast DEFLATE/zlib/gzip compressor and decompressor";
>      license = licenses.mit;
>      homepage = https://github.com/ebiggers/libdeflate;
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

@ryantm Does it make sense that the bot performs this rewrite?
