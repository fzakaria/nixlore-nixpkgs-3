From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldr: add support for darwin
Date: Fri, 03 Aug 2018 02:41:05 +0000
Message-ID: <44384.rc207427199@nixpkgs.nixlore.dev>
In-Reply-To: <44384.rc207416607@nixpkgs.nixlore.dev>
References: <44384@nixpkgs.nixlore.dev> <44384.rc207416607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44384#discussion_r207427199
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tldr/default.nix b/pkgs/tools/misc/tldr/default.nix
> @@ -11,9 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "10ylpiqc06p0qpma72vwksd7hd107s0vlx9c6s9rz4vc3i274lb6";
>    };
>  
> -  buildInputs = [ curl clang libzip ];
> +  buildInputs = [ git curl clang libzip ];

Thanks for the pointer 😄
