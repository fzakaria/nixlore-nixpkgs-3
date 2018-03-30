From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.vxi11: init at 0.9
Date: Fri, 30 Mar 2018 15:24:09 +0000
Message-ID: <38058.rc178311108@nixpkgs.nixlore.dev>
In-Reply-To: <38058.patch.4af9f899bade@nixpkgs.nixlore.dev>
References: <38058@nixpkgs.nixlore.dev> <38058.patch.4af9f899bade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38058#discussion_r178311108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19253,6 +19253,22 @@ EOF
>      };
>    };
>  
> +  vxi11 = buildPythonPackage rec {
> +    name = "python-vxi11-0.9";
> +
> +    src = pkgs.fetchurl {

`fetchPypi`
