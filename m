From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet.sdk: 2.2.6 -> 3.0.100
Date: Wed, 30 Oct 2019 14:47:04 +0000
Message-ID: <72300.rc340660325@nixpkgs.nixlore.dev>
In-Reply-To: <72300.patch.983a0fb24c92@nixpkgs.nixlore.dev>
References: <72300@nixpkgs.nixlore.dev> <72300.patch.983a0fb24c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72300#discussion_r340660325
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -12,14 +12,14 @@ let
>    rpath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc libunwind libuuid icu openssl zlib curl ];
>  in
>    stdenv.mkDerivation rec {
> -    version = "2.2.401";
> -    netCoreVersion = "2.2.6";
> +    version = "3.0.100";
> +    netCoreVersion = "3.0.100";

`netCoreVersion` should be `3.0.0`
