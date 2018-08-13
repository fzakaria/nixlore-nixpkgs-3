From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Mon, 13 Aug 2018 18:45:21 +0000
Message-ID: <44343.rc209717333@nixpkgs.nixlore.dev>
In-Reply-To: <44343.rc208422945@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.rc208422945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r209717333
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -224,7 +216,7 @@ galera = stdenv.mkDerivation rec {
>    version = "25.3.23";
>  
>    src = fetchurl {
> -    url = "https://mirrors.nxthost.com/mariadb/mariadb-10.2.14/galera-${version}/src/galera-${version}.tar.gz";
> +    url = "https://mirrors.nxthost.com/mariadb/mariadb-10.3.8/galera-${version}/src/galera-${version}.tar.gz";

So it's a version update? If so you also need to update the hash, and mark it as such in the commit message
