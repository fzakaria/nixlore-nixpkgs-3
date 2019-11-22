From: "dmrauh" <dmrauh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mnist: init at 0.2.2
Date: Fri, 22 Nov 2019 08:41:49 +0000
Message-ID: <56518.rc349482665@nixpkgs.nixlore.dev>
In-Reply-To: <56518.rc349476766@nixpkgs.nixlore.dev>
References: <56518@nixpkgs.nixlore.dev> <56518.rc349476766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56518#discussion_r349482665
X-GitHub-Login: dmrauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -770,7 +770,9 @@ in {
>  
>    mkl-service = callPackage ../development/python-modules/mkl-service { };
>  
> -  monkeyhex = callPackage ../development/python-modules/monkeyhex { };
> +  mnist = callPackage ../development/python-modules/mnist { };
> +
> +  monkeyhex = callPackage ../development/python-modules/monkeyhex { };

I accidentally added a space after monkeyhex, hence it was added. I fixed it now.
