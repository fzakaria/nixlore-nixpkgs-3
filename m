From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pvlib: init at 0.5.2
Date: Wed, 06 Jun 2018 12:51:44 +0000
Message-ID: <41562.rc193397590@nixpkgs.nixlore.dev>
In-Reply-To: <41562.rc193371531@nixpkgs.nixlore.dev>
References: <41562@nixpkgs.nixlore.dev> <41562.rc193371531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41562#discussion_r193397590
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pvlib/default.nix b/pkgs/development/python-modules/pvlib/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ numpy pandas pytz six ];
> +
> +  # Currently, the PyPI tarball doesn't contain the tests. When that has been
> +  # fixed, enable testing. See: https://github.com/pvlib/pvlib-python/issues/473
> +  checkPhase = "true";

Done.
