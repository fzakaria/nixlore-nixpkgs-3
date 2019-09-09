From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Mon, 09 Sep 2019 12:20:10 +0000
Message-ID: <65222.rc322210457@nixpkgs.nixlore.dev>
In-Reply-To: <65222@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r322210457
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3873,7 +3873,9 @@ in {
>  
>    monotonic = callPackage ../development/python-modules/monotonic { };
>  
> -  MySQL_python = callPackage ../development/python-modules/mysql_python { };
> +  MySQL_python = callPackage ../development/python-modules/mysql_python {

I opened a pr to remove this package: https://github.com/NixOS/nixpkgs/pull/68354
