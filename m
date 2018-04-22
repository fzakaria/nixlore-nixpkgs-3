From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Sun, 22 Apr 2018 22:55:46 +0000
Message-ID: <38371.rc183254646@nixpkgs.nixlore.dev>
In-Reply-To: <38371.rc183254613@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev> <38371.rc183254613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#discussion_r183254646
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -85,9 +85,9 @@ rec {
>    # 4. example of pulling an image. could be used as a base for other images
>    nixFromDockerHub = pullImage {
>      imageName = "nixos/nix";
> -    imageTag = "1.11";
> -    # this hash will need change if the tag is updated at docker hub
> -    sha256 = "0nncn9pn5miygan51w34c2p9qssi96jgsaqv44dxxdprc8pg0g83";
> +    imageDigest = "sha256:20d9485b25ecfd89204e843a962c1bd70e9cc6858d65d7f5fadc340246e2116b";
> +    sha256 = "0mqjy3zq2v6rrhizgb9nvhczl87lcfphq9601wcprdika2jz7qh8";

see nixpkgs/nixos/doc/manual/release-notes/rl-1809.xml
