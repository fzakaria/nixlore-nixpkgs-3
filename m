From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Thu, 20 Feb 2020 21:43:16 +0000
Message-ID: <80552.rc382274047@nixpkgs.nixlore.dev>
In-Reply-To: <80552.rc382073910@nixpkgs.nixlore.dev>
References: <80552@nixpkgs.nixlore.dev> <80552.rc382073910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80552#discussion_r382274047
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-astropy-header/default.nix b/pkgs/development/python-modules/pytest-astropy-header/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "astropy";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "08ly4cqxyj409cf2a8asdby1c4vdkqv4r38l0hlx4qxjkg7wfm5q";
> +  };
> +
> +  checkPhase = "pytest";
> +  checkInputs = [ pytest numpy pytestcov codecov coverage astropy ];

Done. Thanks.
