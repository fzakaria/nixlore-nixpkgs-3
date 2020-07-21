From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-compliance: init at v1.2.11
Date: Tue, 21 Jul 2020 18:52:14 +0000
Message-ID: <85322.rc458317028@nixpkgs.nixlore.dev>
In-Reply-To: <85322.rc441702432@nixpkgs.nixlore.dev>
References: <85322@nixpkgs.nixlore.dev> <85322.rc441702432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85322#discussion_r458317028
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysingleton/default.nix b/pkgs/development/python-modules/pysingleton/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5776e7a4ba0bab26709da604f4e648c5814385fef34010723db3da0d41b0dbcc";
> +  };
> +
> +  # No tests in the Pypi package.
> +  doCheck = false;
> +

done
