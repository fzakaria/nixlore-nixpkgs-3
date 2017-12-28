From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.chainer: init at 3.2.0
Date: Thu, 28 Dec 2017 04:28:49 +0000
Message-ID: <33123.rc158896072@nixpkgs.nixlore.dev>
In-Reply-To: <33123.patch.05573d3e0675@nixpkgs.nixlore.dev>
References: <33123@nixpkgs.nixlore.dev> <33123.patch.05573d3e0675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33123#discussion_r158896072
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = ''
> +      NVIDIA Collective Communications Library.
> +      Multi-GPU and multi-node collective communication primitives.
> +    '';
> +    homepage = "https://developer.nvidia.com/nccl";



When possible, unquoted URLs are preferred.
