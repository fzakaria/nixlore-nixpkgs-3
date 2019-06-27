From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Thu, 27 Jun 2019 22:27:02 +0000
Message-ID: <63692.rc298393788@nixpkgs.nixlore.dev>
In-Reply-To: <63692.patch.ebc7951c27c7@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev> <63692.patch.ebc7951c27c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r298393788
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-django/default.nix b/pkgs/development/python-modules/pylint-django/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pylint-plugin-utils, pylint
> +, django_tables2, factory_boy, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "pylint-django";
> +  version = "2.0.9";
> +

```suggestion
disabled = isPy27

```
