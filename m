From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dipy: init at 1.1.1
Date: Wed, 25 Mar 2020 18:14:16 +0000
Message-ID: <83359.rc398069208@nixpkgs.nixlore.dev>
In-Reply-To: <83359.patch.42cf629738e8@nixpkgs.nixlore.dev>
References: <83359@nixpkgs.nixlore.dev> <83359.patch.42cf629738e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83359#discussion_r398069208
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    scipy
> +    pandas
> +    h5py
> +    nibabel
> +    tables
> +    matplotlib
> +    scikitlearn
> +    statsmodels

these seem to be extras or checkInputs, generally, these are not propagated by default
