From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.black: init at 18.4a0
Date: Wed, 04 Apr 2018 16:43:24 +0000
Message-ID: <38386.rc179208170@nixpkgs.nixlore.dev>
In-Reply-To: <38386.patch.e5189a2894f0@nixpkgs.nixlore.dev>
References: <38386@nixpkgs.nixlore.dev> <38386.patch.e5189a2894f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38386#discussion_r179208170
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "04dffr4wmzs4vf2xj0cxp03hv04x0kk06qyzx6jjrp1mq0z3n2rr";
> +  };
> +
> +  propagatedBuildInputs = [ attrs click ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The uncompromising Python code formatter.";
> +    homepage    = "https://github.com/ambv/black";

no quotes
