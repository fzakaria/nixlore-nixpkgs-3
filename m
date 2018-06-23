From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sklearn-deap: init at 0.2.2
Date: Sat, 23 Jun 2018 15:59:36 +0000
Message-ID: <42372.rc197615926@nixpkgs.nixlore.dev>
In-Reply-To: <42372.patch.c5e91939942a@nixpkgs.nixlore.dev>
References: <42372@nixpkgs.nixlore.dev> <42372.patch.c5e91939942a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42372#discussion_r197615926
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sklearn-deap/default.nix b/pkgs/development/python-modules/sklearn-deap/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "01ynmzxg181xhv2d7bs53zjvk9x2qpxix32sspq54mpigxh13ava";
> +  };
> +
> +  propagatedBuildInputs = [ numpy scipy deap scikitlearn ];
> +
> +  #doCheck = false;

drop comment
