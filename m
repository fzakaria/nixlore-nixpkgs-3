From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.runway-python: init at 0.3.2
Date: Wed, 07 Aug 2019 11:20:24 +0000
Message-ID: <65696.rc311499520@nixpkgs.nixlore.dev>
In-Reply-To: <65696.patch.166a5e040579@nixpkgs.nixlore.dev>
References: <65696@nixpkgs.nixlore.dev> <65696.patch.166a5e040579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65696#discussion_r311499520
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6090,6 +6090,10 @@ in {
>    fastapi = callPackage ../development/python-modules/fastapi { };
>  
>    stringcase = callPackage ../development/python-modules/stringcase { };
> +
> +  runway-python = callPackage ../development/python-modules/runway-python { };
> +
> +  wget = callPackage ../development/python-modules/wget { };

Please create a separate commit for each package.
