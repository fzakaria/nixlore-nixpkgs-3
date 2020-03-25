From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-metric-learning: init at 0.9.81
Date: Wed, 25 Mar 2020 20:28:13 +0000
Message-ID: <80458.rc398147702@nixpkgs.nixlore.dev>
In-Reply-To: <80458.patch.b20f22d4cdf7@nixpkgs.nixlore.dev>
References: <80458@nixpkgs.nixlore.dev> <80458.patch.b20f22d4cdf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80458#discussion_r398147702
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-metric-learning/default.nix b/pkgs/development/python-modules/pytorch-metric-learning/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, fetchPypi
> +, isPy27
> +, numpy
> +, scikitlearn
> +, pytorch
> +, torchvision
> +, tqdm
> +, lib

Move lib to top by convention
