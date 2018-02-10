From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 13:36:37 +0000
Message-ID: <34809.rc167399128@nixpkgs.nixlore.dev>
In-Reply-To: <34809.rc167398964@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev> <34809.rc167398964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#discussion_r167399128
X-GitHub-Login: dotlambda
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

Well, if you're not sure, then better remove the line completely. But feel free to add yourself once you're convinced to stick with NixOS :)
At the very least, you're using it because you're using neovim. So a maintained package does benefit you (and others).
