From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 15:41:43 +0000
Message-ID: <54425.rc249834910@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.cd878d09d9de@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.cd878d09d9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249834910
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    flake8
> +    pytest
> +    pytestcov
> +    pep8-naming
> +    pytest-ordering
> +  ];
> +
> +  # Exclude broken and outdated test in root directory from 5 years ago, test_load_asc_bench.py

That comment seems to be outdated.
