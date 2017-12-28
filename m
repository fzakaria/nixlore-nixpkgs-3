From: "hyphon81" <hyphon81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.chainer: init at 3.2.0
Date: Thu, 28 Dec 2017 09:59:38 +0000
Message-ID: <33123.rc158921730@nixpkgs.nixlore.dev>
In-Reply-To: <33123.rc158915546@nixpkgs.nixlore.dev>
References: <33123@nixpkgs.nixlore.dev> <33123.rc158915546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33123#discussion_r158921730
X-GitHub-Login: hyphon81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  propagatedBuildInputs = [
> +    cudatoolkit
> +  ];
> +
> +  BUILDDIR = "./";
> +  PREFIX = "$out";
> +  CUDA_HOME = "${cudatoolkit}";
> +  CUDA_LIB = "${cudatoolkit.lib}/lib";

Thanks!
