From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: init at 0.1.7
Date: Wed, 27 May 2020 15:20:05 +0000
Message-ID: <89000.rc431224137@nixpkgs.nixlore.dev>
In-Reply-To: <89000.rc430867512@nixpkgs.nixlore.dev>
References: <89000@nixpkgs.nixlore.dev> <89000.rc430867512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89000#discussion_r431224137
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [
> +    pybind11
> +  ];
> +
> +  buildInputs = [
> +    setuptools_scm
> +    pytestrunner
> +  ];

resolved
