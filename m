From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Sun, 23 Jun 2019 17:02:59 +0000
Message-ID: <63692.rc296489869@nixpkgs.nixlore.dev>
In-Reply-To: <63692@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r296489869
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django_tables2/default.nix b/pkgs/development/python-modules/django_tables2/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [ django ];
> +
> +  # test files not included in package
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "django-tables2 - An app for creating HTML tables";

```suggestion
    description = "An app for creating HTML tables";
```
