From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libnacl: init at 1.5.0
Date: Sat, 18 Mar 2017 20:03:57 +0000
Message-ID: <24020.rc106789723@nixpkgs.nixlore.dev>
In-Reply-To: <24020.patch.597865725f89@nixpkgs.nixlore.dev>
References: <24020@nixpkgs.nixlore.dev> <24020.patch.597865725f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24020#discussion_r106789723
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13867,6 +13867,30 @@ in {
>      clblas = pkgs.clblas-cuda;
>    };
>  
> +    libnacl = buildPythonPackage rec {

move expression to `pkgs/development/python-modules/libnacl/default.nix`
