From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.django_extensions : init at 1.8.1
Date: Sun, 23 Jul 2017 13:39:07 +0000
Message-ID: <27378.rc128919781@nixpkgs.nixlore.dev>
In-Reply-To: <27378.rc127695710@nixpkgs.nixlore.dev>
References: <27378@nixpkgs.nixlore.dev> <27378.rc127695710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27378#discussion_r128919781
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [ django six ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A collection of custom extensions for the Django Framework";
> +    homepage = https://github.com/django-extensions/django-extensions;
> +    licenses = [ licenses.mit ];
> +  };

The python packaging part can be handled by core maintainers. Often is more important to have someone, who knows how the library is supposed to work and have ways to use/test newer versions of it.
