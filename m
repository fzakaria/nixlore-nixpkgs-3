From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: init at 0.1.7
Date: Wed, 27 May 2020 16:14:49 +0000
Message-ID: <89000.rc431269066@nixpkgs.nixlore.dev>
In-Reply-To: <89000.rc431264541@nixpkgs.nixlore.dev>
References: <89000@nixpkgs.nixlore.dev> <89000.rc431264541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89000#discussion_r431269066
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "duckdb";
> +  version = duckdb.version;
> +
> +  src = duckdb.src;

resolved.
