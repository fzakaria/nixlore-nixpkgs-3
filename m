From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.aplpy: init at 2.0.3
Date: Wed, 13 Feb 2019 23:16:59 +0000
Message-ID: <55711.rc256631678@nixpkgs.nixlore.dev>
In-Reply-To: <55711.rc256492926@nixpkgs.nixlore.dev>
References: <55711@nixpkgs.nixlore.dev> <55711.rc256492926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55711#discussion_r256631678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ numpy astropy astropy-healpix scipy ];
> +
> +  meta = with lib; {
> +    description = "Reproject astronomical images";
> +    homepage = https://reproject.readthedocs.io;
> +    license = licenses.bsdOriginal;

"BSD" can mean anything :)
