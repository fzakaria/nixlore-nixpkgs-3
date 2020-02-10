From: "jm2dev" <jm2dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wordcloud: init at 1.6.0
Date: Mon, 10 Feb 2020 23:10:38 +0000
Message-ID: <79388.rc377372383@nixpkgs.nixlore.dev>
In-Reply-To: <79388.rc377300005@nixpkgs.nixlore.dev>
References: <79388@nixpkgs.nixlore.dev> <79388.rc377300005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79388#discussion_r377372383
X-GitHub-Login: jm2dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wordcloud/default.nix b/pkgs/development/python-modules/wordcloud/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "1ncjr90m3w3b4zi23kw6ai11gxahdyah96x8jb2yn2x4573022x2";
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib numpy pillow ];
> +
> +  # Tests require extra dependencies
> +  checkInputs = [ codecov coverage flake8 mock pytest pytestcov pytest-sugar setuptools twine wheel ];
> +  checkPhase = ''

Sorry, my fault for missing the comment. Just added.
