From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudatoolkit: add 10.1.243
Date: Tue, 17 Sep 2019 11:09:58 +0000
Message-ID: <68954.rc325108819@nixpkgs.nixlore.dev>
In-Reply-To: <68954.patch.78aff37ff113@nixpkgs.nixlore.dev>
References: <68954@nixpkgs.nixlore.dev> <68954.patch.78aff37ff113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68954#discussion_r325108819
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
> @@ -304,5 +318,13 @@ in rec {
> [...]
> +    version = "10.1.243";
> +    url = "https://developer.download.nvidia.com/compute/cuda/10.1/Prod/local_installers/cuda_10.1.243_418.87.00_linux.run";
> +    sha256 = "0caxhlv2bdq863dfp6wj7nad66ml81vasq2ayf11psvq2b12vhp7";
> +
> +    gcc = gcc7;
> +  };
> +
>    cudatoolkit_10 = cudatoolkit_10_0;

We probably want to default to cudatoolkit_10_1 here.
