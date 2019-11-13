From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Wed, 13 Nov 2019 21:05:54 +0000
Message-ID: <73074.rc346001141@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.4cb6a88b3811@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.4cb6a88b3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346001141
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prance/default.nix b/pkgs/development/python-modules/prance/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # many tests require network connection
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Resolving Swagger/OpenAPI 2.0 and 3.0.0 Parser";
> +    homepage = https://github.com/jfinkhaeuser/prance;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.costrouc ];

should probably remove costrouc as a maintainer
