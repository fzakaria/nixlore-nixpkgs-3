From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 16:04:45 +0000
Message-ID: <44086.rc251038170@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251038170
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    PYTHONPATH="$(pwd):$PYTHONPATH" \
> +    DJANGO_SETTINGS_MODULE=crispy_forms.tests.test_settings \
> +      pytest crispy_forms/tests
> +  '';
> +
> +  meta = with lib; {
> +    description = "The best way to have DRY Django forms";
> +    homepage = http://github.com/maraujop/django-crispy-forms;

```suggestion
    homepage = https://github.com/maraujop/django-crispy-forms;
```
