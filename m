From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 07:35:45 +0000
Message-ID: <40391.rc187766994@nixpkgs.nixlore.dev>
In-Reply-To: <40391.patch.5efce7c43d26@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev> <40391.patch.5efce7c43d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#discussion_r187766994
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2843,20 +2843,39 @@ in {
> [...]
> +      description = "Git Object Database";
> +      maintainers = with maintainers; [ ];
> +      homepage = https://github.com/gitpython-developers/gitdb;
> +      license = licenses.bsd3;
> +    };
>    };
>  
>    GitPython = buildPythonPackage rec {

Can you also move this while you're at it.
