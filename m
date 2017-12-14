From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 14 Dec 2017 13:36:46 +0000
Message-ID: <32416.rc156944543@nixpkgs.nixlore.dev>
In-Reply-To: <32416.rc155959376@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.rc155959376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r156944543
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, Theano
> +, pandas
> +, patsy
> +, joblib
> +, tqdm
> +, six
> +, h5py
> +, run-tests ? false # these are quite heavy

fixed, thank you
