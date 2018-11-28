From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 01:46:50 +0000
Message-ID: <51080.rc236914403@nixpkgs.nixlore.dev>
In-Reply-To: <51080.rc236902504@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev> <51080.rc236902504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#discussion_r236914403
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbval/default.nix b/pkgs/development/python-modules/nbval/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [ glibcLocales ];
> +  propagatedBuildInputs = [ coverage ipykernel jupyter_client nbformat pytest six ];
> +
> +  # tests freeze
> +  doCheck = false;
> +
> +  checkPhase = ''

You encouraged me to make the tests pass. Got it working
