From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Fri, 20 Apr 2018 10:27:07 +0000
Message-ID: <39120.rc183009605@nixpkgs.nixlore.dev>
In-Reply-To: <39120.patch.54cf5d935893@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev> <39120.patch.54cf5d935893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#discussion_r183009605
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    numpy
> +  ];
> +
> +  #Checks are failing due to missing TTY, which won't exist.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/scikit-hep/uproot";

no quotes
