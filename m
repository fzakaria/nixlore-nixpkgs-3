From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-pack: 0.8.1 -> 0.9.1
Date: Tue, 11 Feb 2020 18:18:16 +0000
Message-ID: <79824.rc377811727@nixpkgs.nixlore.dev>
In-Reply-To: <79824.patch.40297b79c6da@nixpkgs.nixlore.dev>
References: <79824@nixpkgs.nixlore.dev> <79824.patch.40297b79c6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79824#discussion_r377811727
X-GitHub-Login: FRidh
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

could you add a comment here with the explanation, its not common at all that we choose a different ssl library.
