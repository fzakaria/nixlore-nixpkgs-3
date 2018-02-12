From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Mon, 12 Feb 2018 08:11:24 +0000
Message-ID: <34872.rc167485147@nixpkgs.nixlore.dev>
In-Reply-To: <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev> <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#discussion_r167485147
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/conda/default.nix b/pkgs/development/interpreters/conda/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    '';
> +
> +    meta = {
> +      description = "Conda is a package manager for Python";
> +      homepage = https://conda.io/;
> +      platforms = lib.platforms.linux;
> +      license = lib.licenses.bsd3;
> +      maintainers = with lib.maintainers; [ jluttine fridh bhipple ];

Please remove me from the maintainers. I don't intend to use it.
