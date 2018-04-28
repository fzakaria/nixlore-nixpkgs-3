From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 19:37:58 +0000
Message-ID: <39660.rc184863346@nixpkgs.nixlore.dev>
In-Reply-To: <39660.patch.df94f31bf1e8@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev> <39660.patch.df94f31bf1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660#discussion_r184863346
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patsy/default.nix b/pkgs/development/python-modules/patsy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0fw888zd2s7f5zxm9f98ss93qhwv0sqnbdy21ipj33ccqgakhpz0";
> +  };
> +
> +  doCheck = true;

no need for this, it is set automatically
