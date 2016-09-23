From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Fri, 23 Sep 2016 12:43:09 +0000
Message-ID: <18837.rc80236535@nixpkgs.nixlore.dev>
In-Reply-To: <18837.rc80025157@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.rc80025157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80236535
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpointmatcher/default.nix b/pkgs/development/libraries/libpointmatcher/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  inherit eigen;
> +  cmakeFlags = "
> +    -DEIGEN_INCLUDE_DIR=${eigen}/include/eigen3
> +  ";
> +
> +  # doCheck = true;
> +  # checkTarget = "test";
> +  # TODO: https://github.com/ethz-asl/libpointmatcher#testing

m(

Scratch that. The working directory already was `/tmp/nix-build.../build`.
