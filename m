From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 01 Jul 2018 22:19:18 +0000
Message-ID: <42807.rc199363464@nixpkgs.nixlore.dev>
In-Reply-To: <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r199363464
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2800,6 +2800,8 @@ in {
>  
>    mpyq = callPackage ../development/python-modules/mpyq { };
>  
> +  onnx = callPackage ../development/python-modules/onnx { };

The attributes should be ordered alphabetically.
