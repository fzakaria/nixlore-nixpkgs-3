From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add sundials
Date: Sun, 11 Mar 2018 17:06:27 +0000
Message-ID: <36526.rc173661885@nixpkgs.nixlore.dev>
In-Reply-To: <36526.rc173656991@nixpkgs.nixlore.dev>
References: <36526@nixpkgs.nixlore.dev> <36526.rc173656991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36526#discussion_r173661885
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  
> +  buildInputs = [ cmake python ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Suite of nonlinear differential/algebraic equation solvers";
> +    homepage    = https://computation.llnl.gov/casc/sundials/main.html;
> +    platforms   = platforms.all;
> +    maintainers = [ idontgetoutmuch ];

Please note that you must refer to `maintainers.idontgetoutmuch` here.
