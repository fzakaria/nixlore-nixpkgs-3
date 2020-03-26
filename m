From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.nevergrad: init at 0.3.2
Date: Thu, 26 Mar 2020 08:12:50 +0000
Message-ID: <80424.rc398383072@nixpkgs.nixlore.dev>
In-Reply-To: <80424.rc398145692@nixpkgs.nixlore.dev>
References: <80424@nixpkgs.nixlore.dev> <80424.rc398145692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80424#discussion_r398383072
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nevergrad/default.nix b/pkgs/development/python-modules/nevergrad/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, cma
> +, gym 
> +, matplotlib
> +, pandas
> +, pytorch
> +, pytest
> +, typing-extensions
> +, opencv4

Fixed. Thanks.
