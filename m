From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: init at 0.8.0
Date: Tue, 26 May 2020 00:32:36 +0000
Message-ID: <76997.rc430105199@nixpkgs.nixlore.dev>
In-Reply-To: <76997.rc430102230@nixpkgs.nixlore.dev>
References: <76997@nixpkgs.nixlore.dev> <76997.rc430102230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76997#discussion_r430105199
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1l576dws9drjakfsn0pfpbr48b21vpxv3vd3dz8lkbn8q71zs22r";
> +  };
> +
> +  propagatedBuildInputs = [ numpy pytorch scikitlearn scipy tabulate tqdm ];
> +  checkInputs = [ pytest pytestcov flaky pandas ];

Done.
