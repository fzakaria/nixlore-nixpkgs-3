From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 09:36:50 +0000
Message-ID: <38577.rc179941828@nixpkgs.nixlore.dev>
In-Reply-To: <38577.patch.e0fc3b5fa170@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev> <38577.patch.e0fc3b5fa170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#discussion_r179941828
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20532,6 +20532,8 @@ with pkgs;
>  
>    moltengamepad = callPackage ../misc/drivers/moltengamepad { };
>  
> +  openzwave = callPackage ../misc/drivers/openzwave { };

I think this belongs in `pkgs/development/libraries`.
