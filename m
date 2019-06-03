From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strategies: init at 0.2.3
Date: Mon, 03 Jun 2019 18:44:43 +0000
Message-ID: <62627.rc289983232@nixpkgs.nixlore.dev>
In-Reply-To: <62627.rc289979981@nixpkgs.nixlore.dev>
References: <62627@nixpkgs.nixlore.dev> <62627.rc289979981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62627#discussion_r289983232
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/strategies/default.nix b/pkgs/development/python-modules/strategies/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "02i4ydrs9k61p8iv2vl2akks8p9gc88rw8031wlwb1zqsyjmb328";
> +  };
> +
> +  propagatedBuildInputs = [ multipledispatch toolz ];
> +  checkInputs = [ pytest ];
> +
> +  meta = {

Sympy doesn't have it too: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/sympy/default.nix#L37
