From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 14 Dec 2017 13:33:49 +0000
Message-ID: <32416.rc156943856@nixpkgs.nixlore.dev>
In-Reply-To: <32416.rc155577857@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.rc155577857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r156943856
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    h5py
> +    pandas
> +    patsy
> +    tqdm
> +    joblib
> +  ];
> +
> +  doCheck = false;

I disabled the tests and left a note on this peculiarity.
