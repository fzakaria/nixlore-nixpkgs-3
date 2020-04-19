From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 10:25:27 +0000
Message-ID: <85542.rc410872150@nixpkgs.nixlore.dev>
In-Reply-To: <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410872150
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/minicargo.nix b/pkgs/development/compilers/mrustc/minicargo.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "A minimalist builder for Rust";
> +    longDescription = ''
> +      A minimalist builder for Rust, similar to Cargo but written in C++.
> +      Designed to work with mrustc to build Rust projects
> +      (like the Rust compiler itself).
> +    '';
> +    homepage = https://github.com/thepowersgang/mrustc;

use quotes
