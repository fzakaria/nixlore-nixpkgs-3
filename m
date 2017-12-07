From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 07 Dec 2017 19:54:33 +0000
Message-ID: <32416.rc155623965@nixpkgs.nixlore.dev>
In-Reply-To: <32416.rc155578160@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.rc155578160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r155623965
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    patsy
> +    tqdm
> +    joblib
> +  ];
> +
> +  doCheck = false;
> +
> +  src = fetchurl {

fixed
