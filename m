From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 20 Oct 2016 13:36:03 +0000
Message-ID: <16540.rc84283139@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.437bdc5e4bc2@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.437bdc5e4bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r84283139
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/toolchain.nix b/pkgs/development/tools/xcbuild/toolchain.nix
> @@ -58,28 +59,30 @@ stdenv.mkDerivation {
> [...]
> +  '';
>  }
>  
>  # other commands in /bin/
>  #   asa
> -#   bison
>  #   c89
>  #   c99

I think `c89` and `c99` are entry points for `clang`, but I don't know what produces them.
