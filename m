From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump django-contrib, django-hijack, django-hijack-admin
Date: Sun, 20 Jan 2019 09:58:58 +0000
Message-ID: <54328.rc249271861@nixpkgs.nixlore.dev>
In-Reply-To: <54328.patch.c9912dbf9d47@nixpkgs.nixlore.dev>
References: <54328@nixpkgs.nixlore.dev> <54328.patch.c9912dbf9d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54328#discussion_r249271861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-hijack/default.nix b/pkgs/development/python-modules/django-hijack/default.nix
> @@ -3,15 +3,15 @@
>  }:
>  buildPythonPackage rec {
>    pname = "django-hijack";
> -  version = "2.1.9";
> +  version = "2.1.10";
>    name = pname + "-" + version;

Remove this line.
