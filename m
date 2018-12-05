From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leela-zero: init at 0.16
Date: Wed, 05 Dec 2018 12:43:07 +0000
Message-ID: <51562.rc239049293@nixpkgs.nixlore.dev>
In-Reply-To: <51562.rc239035526@nixpkgs.nixlore.dev>
References: <51562@nixpkgs.nixlore.dev> <51562.rc239035526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51562#discussion_r239049293
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/leela-zero/default.nix b/pkgs/games/leela-zero/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "12v6ngyd51qw0v8cwpwxwrk6hczha5abr9zcwipy8sgfmvv11blm";
> +  };
> +
> +  buildInputs = [ boost eigen opencl-headers ocl-icd zlib openblas ];
> +
> +  enableParallelBuilding = true;
> +
> +  sourceRoot = "source/src";

Ah, very cool.
