From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdeflate: 1.3 -> 1.5
Date: Sun, 12 Jan 2020 05:40:59 +0000
Message-ID: <77128.rc365559145@nixpkgs.nixlore.dev>
In-Reply-To: <77128.rc365555348@nixpkgs.nixlore.dev>
References: <77128@nixpkgs.nixlore.dev> <77128.rc365555348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77128#discussion_r365559145
X-GitHub-Login: ryantm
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

It didn't. https://github.com/NixOS/nixpkgs/pull/77128/commits/2170b1eac54259b4e641ca49b6448cb3edf8892f
