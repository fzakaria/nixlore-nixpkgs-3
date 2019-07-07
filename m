From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Sun, 07 Jul 2019 20:30:33 +0000
Message-ID: <63692.rc300883927@nixpkgs.nixlore.dev>
In-Reply-To: <63692.rc298412484@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev> <63692.rc298412484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r300883927
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-tables2/default.nix b/pkgs/development/python-modules/django-tables2/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  propagatedBuildInputs = [ django ];
> +
> +  # test files not included in package
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "An app for creating HTML tables";
> +    homepage = https://django-tables2.readthedocs.io/en/latest/;

Why is this so? Would you mind sharing a link?
