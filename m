From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-pack: 0.8.1 -> 0.9.1
Date: Wed, 12 Feb 2020 01:13:12 +0000
Message-ID: <79824.rc377991869@nixpkgs.nixlore.dev>
In-Reply-To: <79824.rc377811727@nixpkgs.nixlore.dev>
References: <79824@nixpkgs.nixlore.dev> <79824.rc377811727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79824#discussion_r377991869
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasm-pack/default.nix b/pkgs/development/tools/wasm-pack/default.nix
> @@ -2,32 +2,31 @@
> [...]
>  
> -  cargoSha256 = "0hp68w5mvk725gzbmlgl8j6wa1dv2fydil7jvq0f09mzxxaqrwcs";
> +  cargoSha256 = "095gk6lcck5864wjhrkhgnkxn9pzcg82xk5p94br7lmf15y9gc7j";
>  
>    nativeBuildInputs = [ pkgconfig ];
>  
> -  buildInputs = [ openssl ]
> +  buildInputs = [ libressl ]

An oversight on my part. Added explanation in 40297b79c6daa6ed194fe783972d29e66253c485

Thanks for the review!
