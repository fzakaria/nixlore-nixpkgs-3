From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kconfiglib: init at 10.36.0
Date: Thu, 24 Jan 2019 14:23:48 +0000
Message-ID: <54537.rc250624312@nixpkgs.nixlore.dev>
In-Reply-To: <54537.r196052877@nixpkgs.nixlore.dev>
References: <54537@nixpkgs.nixlore.dev> <54537.r196052877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54537#discussion_r250624312
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Kconfiglib/default.nix b/pkgs/development/python-modules/Kconfiglib/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A flexible Python 2/3 Kconfig implementation and library";
> +    homepage = https://github.com/ulfalizer/Kconfiglib;
> +    maintainers = with maintainers; [ teto ];
> +  };

`license`?
