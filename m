From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.livereload: init at 2.5.0
Date: Sat, 24 Dec 2016 08:01:51 +0000
Message-ID: <21377.rc93814388@nixpkgs.nixlore.dev>
In-Reply-To: <21377.rc93804937@nixpkgs.nixlore.dev>
References: <21377@nixpkgs.nixlore.dev> <21377.rc93804937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21377#discussion_r93814388
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13825,6 +13825,28 @@ in {
>      };
>    };
>  
> +  livereload = buildPythonPackage rec {
> +    name = "livereload-${version}";
> +    version = "2.5.0";
> +
> +    src = pkgs.fetchFromGitHub {

are the tests also run on all interpreter versions?
