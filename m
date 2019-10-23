From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire-ml: init at 0.1.0
Date: Wed, 23 Oct 2019 19:21:58 +0000
Message-ID: <71513.rc338233578@nixpkgs.nixlore.dev>
In-Reply-To: <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
References: <71513@nixpkgs.nixlore.dev> <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71513#discussion_r338233578
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire-ml/default.nix b/pkgs/development/libraries/arrayfire-ml/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      ArrayFire ML is a C and C++ machine learning library built on top of the ArrayFire library.
> +      This library leverages arrayfire's cross platform support to provide high performance machine learning algorithms for multi-core CPUs, NVIDIA and AMD GPUs, and other accelerators.
> +    '';
> +    license = licenses.bsd3;
> +    homepage = "https://arrayfire.com/";
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = with maintainers; [ chessai ];
> +    inherit version;

remove the version here, it's not needed in meta
