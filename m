From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 09 Sep 2019 09:30:01 +0000
Message-ID: <53416.rc322145917@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r285378231@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r285378231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r322145917
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-versatileimagefield/default.nix b/pkgs/development/python-modules/django-versatileimagefield/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ pillow ];
> +
> +  # tests not included with pypi release
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A drop-in replacement for django's ImageField that provides a flexible, intuitive and easily-extensible interface for creating new images from the one assigned to the field";
> +    homepage = "http://github.com/respondcreate/django-versatileimagefield/";

```suggestion
    homepage = "https://github.com/respondcreate/django-versatileimagefield/";
```
