From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planarity: init at 3.0.0.5
Date: Fri, 13 Apr 2018 09:58:55 +0000
Message-ID: <38800.rc181341383@nixpkgs.nixlore.dev>
In-Reply-To: <38800.patch.d2d7f6e3ae8d@nixpkgs.nixlore.dev>
References: <38800@nixpkgs.nixlore.dev> <38800.patch.d2d7f6e3ae8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38800#discussion_r181341383
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/planarity/default.nix b/pkgs/development/libraries/science/math/planarity/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/graph-algorithms/edge-addition-planarity-suite;
> +    description = "A library for implementing graph algorithms";
> +    license = with licenses; [ gpl2 ];
> +    maintainers = with maintainers; [ timokau ];
> +    platforms = platforms.all;

`platforms.unix`
