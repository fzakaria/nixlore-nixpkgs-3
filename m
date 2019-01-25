From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 16:01:38 +0000
Message-ID: <44086.rc251037080@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251037080
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  checkInputs = [ django django-crispy-forms djangorestframework mock pytz ];
> +
> +  checkPhase = "${python.interpreter} runtests.py";
> +
> +  meta = with lib; {
> +    description = "Django-filter is a reusable Django application for allowing users to filter querysets dynamically.";
> +    homepage = https://github.com/carltongibson/django-filter;
> +    license = licenses.bsdOriginal;

https://github.com/carltongibson/django-filter/blob/master/LICENSE looks like the 3-clause
