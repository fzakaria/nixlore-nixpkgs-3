From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] tensorflow: 1.15.0 -> 1.15.1
Date: Mon, 02 Mar 2020 12:39:44 +0000
Message-ID: <81495.rc386368576@nixpkgs.nixlore.dev>
In-Reply-To: <81495.patch.21b9732b7865@nixpkgs.nixlore.dev>
References: <81495@nixpkgs.nixlore.dev> <81495.patch.21b9732b7865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81495#discussion_r386368576
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6573,7 +6573,7 @@ in {
>      cudatoolkit = pkgs.cudatoolkit_10;
>      cudnn = pkgs.cudnn_cudatoolkit_10;
>      nccl = pkgs.nccl_cudatoolkit_10;
> -    openssl = pkgs.openssl_1_0_2;
> +    openssl = pkgs.openssl_1_1;

You can remove this line entirely because `openssl_1_1` is the default openssl.
