From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cvxpy
Date: Fri, 19 Apr 2019 10:40:00 +0000
Message-ID: <59518.rc276959387@nixpkgs.nixlore.dev>
In-Reply-To: <59518.rc275180440@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev> <59518.rc275180440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518#discussion_r276959387
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  # Tests not discovered correctly on python3 unless nosetests invoked
> +  # explicitly.
> +  checkPhase = "nosetests -v";
> +
> +  meta = {
> +    description = "A Python-embedded modeling language for convex optimization problems.";

done
