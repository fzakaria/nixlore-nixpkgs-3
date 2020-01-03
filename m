From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.compiledb: init at 0.10.1 + dependencies
Date: Fri, 03 Jan 2020 10:04:49 +0000
Message-ID: <76654.rc362756829@nixpkgs.nixlore.dev>
In-Reply-To: <76654.rc362584692@nixpkgs.nixlore.dev>
References: <76654@nixpkgs.nixlore.dev> <76654.rc362584692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76654#discussion_r362756829
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5209,6 +5213,8 @@ in {
>  
>    shippai = callPackage ../development/python-modules/shippai {};
>  
> +  shutilwhich = callPackage ../development/python-modules/shutilwhich { };

looking at their install_requires, it appears they have it for all version. Sad :(
