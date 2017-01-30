From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Nikola CMS: init at 7.8.3
Date: Mon, 30 Jan 2017 17:05:46 +0000
Message-ID: <22147.rc98488839@nixpkgs.nixlore.dev>
In-Reply-To: <22147.patch.5b752476ef98@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev> <22147.patch.5b752476ef98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147#discussion_r98488839
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12673,6 +12694,21 @@ in {
> [...]
>    };
>  
> +  husl = buildPythonPackage rec {
> +    pname    = "husl";
> +    name    = "${pname}-${version}";
> +    version = "4.0.3";
> +
> +    # ImportError: No module named tests

ok...and how come? Should the test runner be invoked differently, or are tests simply missing? Just stating there was an importerror is not sufficient.
