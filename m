From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.django-simple-captcha: init at 0.5.12
Date: Thu, 26 Dec 2019 16:59:06 +0000
Message-ID: <76515.rc361494595@nixpkgs.nixlore.dev>
In-Reply-To: <76515.patch.c080f3f85ae1@nixpkgs.nixlore.dev>
References: <76515@nixpkgs.nixlore.dev> <76515.patch.c080f3f85ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76515#discussion_r361494595
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-simple-captcha/default.nix b/pkgs/development/python-modules/django-simple-captcha/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "django-simple-captcha";
> +  version = "0.5.12";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256:1g92sdgcb81r3il34pg0z210cz6wm14k00b558nshai8br1g09gw";
> +    extension = "zip";
> +  };

```suggestion
  };

```
