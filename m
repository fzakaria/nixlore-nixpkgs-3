From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 13:33:11 +0000
Message-ID: <34809.rc167399054@nixpkgs.nixlore.dev>
In-Reply-To: <34809.rc167398964@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev> <34809.rc167398964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#discussion_r167399054
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgpack/default.nix b/pkgs/development/python-modules/msgpack/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +    checkInputs = [ pytest ];
> +
> +    meta = {
> +      homepage = https://github.com/msgpack/msgpack-python;
> +      description = "MessagePack serializer implementation for Python";
> +      license = lib.licenses.asl20;
> +      # maintainer =  ?? ;

Hmm, I don't use it myself. Just wanted to update the version to get the neovim python client going again at version 0.2.1. Isn't that a bit weak motivation to declare myself maintainer and actually I am just trying nixos at the moment. I don't know how long I will be around at nixos.
