From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Thu, 20 Feb 2020 08:20:30 +0000
Message-ID: <80552.rc381843069@nixpkgs.nixlore.dev>
In-Reply-To: <80552.rc381624120@nixpkgs.nixlore.dev>
References: <80552@nixpkgs.nixlore.dev> <80552.rc381624120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80552#discussion_r381843069
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-astropy-header/default.nix b/pkgs/development/python-modules/pytest-astropy-header/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1y87agr324p6x5gvhziymxjlw54pyn4gqnd49papbl941djpkp5g";
> +  };
> +
> +  nativeBuildInputs = [ pytest ];

Fixed in updated PR
