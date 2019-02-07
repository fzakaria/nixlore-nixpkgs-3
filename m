From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pythonPackages.django-storages: init at 1.7.1
Date: Thu, 07 Feb 2019 00:35:19 +0000
Message-ID: <55030.rc254509034@nixpkgs.nixlore.dev>
In-Reply-To: <55030.patch.1f956808b1ab@nixpkgs.nixlore.dev>
References: <55030@nixpkgs.nixlore.dev> <55030.patch.1f956808b1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55030#discussion_r254509034
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-storages/default.nix b/pkgs/development/python-modules/django-storages/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # django.core.exceptions.ImproperlyConfigured
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Provide a variety of Django storage backends";
> +    homepage = https://github.com/jschneier/django-storages;
> +    maintainers = with maintainers; [ Krajiyah ];
> +    # license = with licenses; [ ??? ]; # not sure what license that is

Also 3-clause bsd.
