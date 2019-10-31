From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Thu, 31 Oct 2019 08:07:46 +0000
Message-ID: <67187.rc341000396@nixpkgs.nixlore.dev>
In-Reply-To: <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev> <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#discussion_r341000396
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "tiledb";
> +  version = "1.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "TileDB-Inc";
> +    repo = "TileDB";
> +    rev = "0eb1eba7a9ff0ada0165bd61c84239bec9cf0f00";

allow for bot to update this package
```suggestion
    rev = version;
```
