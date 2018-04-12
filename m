From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-autoindex: init at 0.6
Date: Thu, 12 Apr 2018 10:54:35 +0000
Message-ID: <38784.rc181040684@nixpkgs.nixlore.dev>
In-Reply-To: <38784.patch.a8f9fc1c1647@nixpkgs.nixlore.dev>
References: <38784@nixpkgs.nixlore.dev> <38784.patch.a8f9fc1c1647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38784#discussion_r181040684
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    future
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The mod_autoindex for Flask";
> +    longDescription = ''
> +      Flask-AutoIndex generates an index page for your Flask application automatically.
> +      The result just like mod_autoindex, but the look is more awesome!

I think there's a verb missing
