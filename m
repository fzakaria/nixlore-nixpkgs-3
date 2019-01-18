From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] djangorestframework-jwt: init at 1.11.0
Date: Fri, 18 Jan 2019 09:45:28 +0000
Message-ID: <53698.rc248980473@nixpkgs.nixlore.dev>
In-Reply-To: <53698.r194015316@nixpkgs.nixlore.dev>
References: <53698@nixpkgs.nixlore.dev> <53698.r194015316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53698#discussion_r248980473
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rest-auth/default.nix b/pkgs/development/python-modules/django-rest-auth/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ django requests ];
> +
> +  meta = with stdenv.lib; {
> +    description = ''
> +      This app makes it extremely easy to build Django powered SPA's (Single
> +      Page App) or Mobile apps exposing all registration and authentication
> +      related functionality as CBV's (Class Base View) and REST (JSON)
> +      http://www.tivix.com

That's way too long but may be used for `longDescription` if you wish to have one.
