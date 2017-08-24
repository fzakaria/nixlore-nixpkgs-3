From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow1.3 dependencies
Date: Thu, 24 Aug 2017 12:10:41 +0000
Message-ID: <28530.rc134997656@nixpkgs.nixlore.dev>
In-Reply-To: <28530.rc134995159@nixpkgs.nixlore.dev>
References: <28530@nixpkgs.nixlore.dev> <28530.rc134995159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28530#discussion_r134997656
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/8.0-6.0/default.nix b/pkgs/development/libraries/science/math/cudnn/8.0-6.0/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cudatoolkit
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "NVIDIA CUDA Deep Neural Network library (cuDNN)";
> +    homepage = https://developer.nvidia.com/cudnn;
> +    license = stdenv.lib.licenses.unfree;
> +    maintainers = with maintainers; [ mdaiter ];

The maintainer. You add a new expression (I suppose you copied it) adding someone else as maintainer. You've asked the person whether they're willing to maintain this expression?
