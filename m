From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pre-commit and its dependencies
Date: Sat, 27 Oct 2018 12:50:47 +0000
Message-ID: <49163.rc228712024@nixpkgs.nixlore.dev>
In-Reply-To: <49163.patch.3b93708f4f7f@nixpkgs.nixlore.dev>
References: <49163@nixpkgs.nixlore.dev> <49163.patch.3b93708f4f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49163#discussion_r228712024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-resources/default.nix b/pkgs/development/python-modules/importlib-resources/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "1yrf2nyrxigi3f6h4kj7sqxzb4dwkqgqrcb2saprn55ccbh59x3k";
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  pythonPath = [ recursivePthLoader ];
> +  doCheck = false;
> +  propagatedBuildInputs = [ ];

same as above
