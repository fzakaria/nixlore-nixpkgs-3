From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sapi-python-client: init at 0.13.1
Date: Sat, 29 Feb 2020 18:02:12 +0000
Message-ID: <81184.rc386044654@nixpkgs.nixlore.dev>
In-Reply-To: <81184.patch.449cf15159c6@nixpkgs.nixlore.dev>
References: <81184@nixpkgs.nixlore.dev> <81184.patch.449cf15159c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81184#discussion_r386044654
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sapi-python-client/default.nix b/pkgs/development/python-modules/sapi-python-client/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +        rev = "0.1.3"; 
> +    }; 
> +
> +    doCheck = false; # requires API token and an active keboola bucket
> +
> +    nativeBuildInputs = [ git ]; 
> +
> +    propagatedBuildInputs = [ setuptools setuptools_scm ];

setuptools_scm should be in native inputs
