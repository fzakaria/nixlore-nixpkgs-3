From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-anymail: init at 6.1.0
Date: Mon, 12 Aug 2019 21:59:53 +0000
Message-ID: <66350.rc313147312@nixpkgs.nixlore.dev>
In-Reply-To: <66350.rc313140717@nixpkgs.nixlore.dev>
References: <66350@nixpkgs.nixlore.dev> <66350.rc313140717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66350#discussion_r313147312
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [
> +    six
> +    requests
> +    django
> +    boto3
> +  ];
> +
> +  doCheck = false;

dude, you're a magician. thanks for spending time on this and showing me how to do it in the future!
