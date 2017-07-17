From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.django_extensions : init at 1.8.1
Date: Mon, 17 Jul 2017 12:36:12 +0000
Message-ID: <27378.rc127695710@nixpkgs.nixlore.dev>
In-Reply-To: <27378.patch.d903b4fb2323@nixpkgs.nixlore.dev>
References: <27378@nixpkgs.nixlore.dev> <27378.patch.d903b4fb2323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27378#discussion_r127695710
X-GitHub-Login: FRidh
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

Will you maintain this package?
