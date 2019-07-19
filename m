From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zarr: init at 2.3.2
Date: Fri, 19 Jul 2019 18:43:22 +0000
Message-ID: <65027.rc305480541@nixpkgs.nixlore.dev>
In-Reply-To: <65027.patch.e1f3e222bbba@nixpkgs.nixlore.dev>
References: <65027@nixpkgs.nixlore.dev> <65027.patch.e1f3e222bbba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65027#discussion_r305480541
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    sha256 = "086qwlyi01rpgyyyy8bmhh9i7hpksyz33ldci3wdwmhiblyl362y";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools_scm
> +  ];
> +
> +  buildInputs = [

more likely nativeBuildInputs
