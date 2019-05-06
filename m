From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.loo-py: init at 2017.2
Date: Mon, 06 May 2019 16:33:55 +0000
Message-ID: <59657.rc281260599@nixpkgs.nixlore.dev>
In-Reply-To: <59657.patch.fe2d30e1c801@nixpkgs.nixlore.dev>
References: <59657@nixpkgs.nixlore.dev> <59657.patch.fe2d30e1c801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59657#discussion_r281260599
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/symengine/default.nix b/pkgs/development/libraries/symengine/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "symengine";
> +    repo = "symengine";
> +    rev = "v${version}";
> +    sha256 = "1p7hk163rgn1zzvjlq4vskblry3s2rg5bc7xlr08wfqckfr47bqc";
> +  };
> +
> +  buildInputs = [ cmake gmp flint ];

`cmake` - `nativeBuildInputs` surely?
