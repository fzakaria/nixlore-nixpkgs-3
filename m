From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Sat, 20 Jul 2019 12:37:26 +0000
Message-ID: <64195.rc305578701@nixpkgs.nixlore.dev>
In-Reply-To: <64195.rc305578670@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev> <64195.rc305578670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#discussion_r305578701
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/3.x.nix b/pkgs/development/libraries/sundials/3.x.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ python ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Suite of nonlinear differential/algebraic equation solvers";
> +    homepage    = https://computation.llnl.gov/projects/sundials;
> +    platforms   = platforms.all;
> +    maintainers = [ maintainers.idontgetoutmuch ];

Just saying because not everyone is interested in maintaining multiple versions when they're not using those versions themselves.
