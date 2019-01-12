From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyment: init at 0.3.3
Date: Sat, 12 Jan 2019 10:14:29 +0000
Message-ID: <53830.rc247308687@nixpkgs.nixlore.dev>
In-Reply-To: <53830.patch.94de11a8e85c@nixpkgs.nixlore.dev>
References: <53830@nixpkgs.nixlore.dev> <53830.patch.94de11a8e85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53830#discussion_r247308687
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyment/default.nix b/pkgs/development/python-modules/pyment/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/dadadel/pyment;
> +    description = "Create, update or convert docstrings in existing Python files, managing several styles.";
> +    platforms = platforms.all;

remove this line
