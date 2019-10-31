From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Thu, 31 Oct 2019 17:35:39 +0000
Message-ID: <67187.rc341275361@nixpkgs.nixlore.dev>
In-Reply-To: <67187.rc341275098@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev> <67187.rc341275098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#discussion_r341275361
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doCheck = false;
> +
> +  installTargets = "install-tiledb";
> +
> +  meta = with lib; {
> +    description = "TileDB allows you to manage the massive dense and sparse multi-dimensional array data";
> +    homepage = https://github.com/TileDB-Inc/TileDB;
> +    license = licenses.mit;

this should probably be upstreamed to the tiledb repo that their arm build has errors with gcc7
