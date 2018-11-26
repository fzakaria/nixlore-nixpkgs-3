From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-web: init at 0.3.5
Date: Mon, 26 Nov 2018 02:44:31 +0000
Message-ID: <50955.rc236108964@nixpkgs.nixlore.dev>
In-Reply-To: <50955.rc235976032@nixpkgs.nixlore.dev>
References: <50955@nixpkgs.nixlore.dev> <50955.rc235976032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50955#discussion_r236108964
X-GitHub-Login: costrouc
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

Done
