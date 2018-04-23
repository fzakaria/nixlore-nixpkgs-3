From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-autoindex: init at 0.6
Date: Mon, 23 Apr 2018 11:26:49 +0000
Message-ID: <38784.rc183360607@nixpkgs.nixlore.dev>
In-Reply-To: <38784.rc183275955@nixpkgs.nixlore.dev>
References: <38784@nixpkgs.nixlore.dev> <38784.rc183275955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38784#discussion_r183360607
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    flask-silk
> +    future
> +  ];
> +
> +  postInstall = ''
> +    # binary does not run, known issue and fixed in next release (>0.6)
> +    # see https://github.com/sublee/flask-autoindex/pull/32
> +    rm $out/bin/fai

You might be right. Done.
