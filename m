From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.djangorestframework-simplejwt: init at 4.4.0
Date: Wed, 22 Jan 2020 08:09:40 +0000
Message-ID: <78250.rc369415762@nixpkgs.nixlore.dev>
In-Reply-To: <78250.patch.7699bd6403a8@nixpkgs.nixlore.dev>
References: <78250@nixpkgs.nixlore.dev> <78250.patch.7699bd6403a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78250#discussion_r369415762
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-simplejwt/default.nix b/pkgs/development/python-modules/djangorestframework-simplejwt/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  
> +  doCheck = false; # Test raises django.core.exceptions.ImproperlyConfigured
> +  
> +  meta = with lib; {
> +    description = "A minimal JSON Web Token authentication plugin for Django REST Framework";
> +    homepage = "https://github.com/davesque/django-rest-framework-simplejwt";
> +    license = licenses.mit;
> +

```suggestion
```
