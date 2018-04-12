From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-autoindex: init at 0.6
Date: Thu, 12 Apr 2018 10:52:33 +0000
Message-ID: <38784.rc181040239@nixpkgs.nixlore.dev>
In-Reply-To: <38784.rc181033327@nixpkgs.nixlore.dev>
References: <38784@nixpkgs.nixlore.dev> <38784.rc181033327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38784#discussion_r181040239
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    flask-silk
> +    future
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The mod_autoindex for Flask";
> +    longDescription = ''
> +      Flask-AutoIndex generates an index page for your Flask application automatically. The result just like mod_autoindex, but the look is more awesome!

Is there a standard for `longDescription` line length? In my opinion non-semantic linebreaks should be done by whatever renders the description.
