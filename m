From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dash: init at 1.3.0
Date: Thu, 19 Sep 2019 18:22:18 +0000
Message-ID: <69110.rc326318506@nixpkgs.nixlore.dev>
In-Reply-To: <69110.patch.43a6a2082637@nixpkgs.nixlore.dev>
References: <69110@nixpkgs.nixlore.dev> <69110.patch.43a6a2082637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69110#discussion_r326318506
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    dash-table
> +    future
> +    flask
> +    flask-compress
> +    plotly
> +  ];
> +
> +  doCheck = false; # no tests included

is it possible to somehow include the tests for the other packages?
