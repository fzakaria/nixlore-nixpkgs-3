From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 23:25:46 +0000
Message-ID: <61253.rc401967293@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc399450617@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc399450617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401967293
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6736,6 +6738,8 @@ in {
>  
>    tensorly = callPackage ../development/python-modules/tensorly { };
>  
> +  tensorpack = callPackage ../development/python-modules/tensorpack { };

fixed!
