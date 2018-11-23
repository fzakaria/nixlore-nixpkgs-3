From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-web: init at 0.3.5
Date: Fri, 23 Nov 2018 15:42:21 +0000
Message-ID: <50955.rc235976032@nixpkgs.nixlore.dev>
In-Reply-To: <50955.patch.3a9277e5c16d@nixpkgs.nixlore.dev>
References: <50955@nixpkgs.nixlore.dev> <50955.patch.3a9277e5c16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50955#discussion_r235976032
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8948,6 +8948,10 @@ with pkgs;
>  
>    sqlitebrowser = libsForQt5.callPackage ../development/tools/database/sqlitebrowser { };
>  
> +  sqlite-web = callPackage ../development/tools/database/sqlite-web {
> +    pythonPackages = python3Packages;

drop this line
