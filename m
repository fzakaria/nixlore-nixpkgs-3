From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 07 Dec 2017 16:50:13 +0000
Message-ID: <32416.rc155577747@nixpkgs.nixlore.dev>
In-Reply-To: <32416.r81919468@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.r81919468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r155577747
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    matplotlib
> +    # unzip
> +    h5py
> +    pandas
> +    patsy
> +    tqdm
> +    joblib
> +  ];

several packages you mentioned here are dependencies of others. No need to repeat them, although it also doesn't hurt.
