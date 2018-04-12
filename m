From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubiks: init at 20070917
Date: Thu, 12 Apr 2018 17:17:34 +0000
Message-ID: <38803.rc181157948@nixpkgs.nixlore.dev>
In-Reply-To: <38803.patch.1403a614b889@nixpkgs.nixlore.dev>
References: <38803@nixpkgs.nixlore.dev> <38803.patch.1403a614b889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38803#discussion_r181157948
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/rubiks/default.nix b/pkgs/development/libraries/science/math/rubiks/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    (fetchpatch {
> +      url = "https://git.sagemath.org/sage.git/plain/build/pkgs/rubiks/patches/reid-Makefile.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba";
> +      sha256 = "1r311sn012xs135s0d21qwsig2kld7rdcq19nm0zbnklviid57df";
> +    })
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/graph-algorithms/edge-addition-planarity-suite;

That doesn't seem correct
