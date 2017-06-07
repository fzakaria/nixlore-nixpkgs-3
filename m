From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conda: init at miniconda 4.3.11
Date: Wed, 07 Jun 2017 10:54:16 +0000
Message-ID: <26443.rc120593667@nixpkgs.nixlore.dev>
In-Reply-To: <26443.patch.8a5b426f8fb8@nixpkgs.nixlore.dev>
References: <26443@nixpkgs.nixlore.dev> <26443.patch.8a5b426f8fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26443#discussion_r120593667
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/conda/default.nix b/pkgs/development/interpreters/conda/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +        # Just in case one installs a package with pip instead of conda and pip
> +        # needs to compile some C sources
> +        gcc
> +
> +        # Add any other packages here, for instance:
> +        emacs
> +        git

Perhaps emacs and git should be removed? They were just my personal requirements, not relevant for conda itself.
