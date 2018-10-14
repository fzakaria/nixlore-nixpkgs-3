From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.scikit-bio: init at 0.5.4
Date: Sun, 14 Oct 2018 14:00:49 +0000
Message-ID: <48190.rc224993829@nixpkgs.nixlore.dev>
In-Reply-To: <48190.rc224952862@nixpkgs.nixlore.dev>
References: <48190@nixpkgs.nixlore.dev> <48190.rc224952862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48190#discussion_r224993829
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lockfile/default.nix b/pkgs/development/python-modules/lockfile/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.12.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "6aed02de03cba24efabcd600b30540140634fc06cfa603822d508d5361e9f799";
> +  };
> +
> +  buildInputs = [ pbr nose ];

fixed
