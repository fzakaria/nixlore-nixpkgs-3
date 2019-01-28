From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Mon, 28 Jan 2019 15:43:38 +0000
Message-ID: <54813.rc251470248@nixpkgs.nixlore.dev>
In-Reply-To: <54813.rc251456985@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.rc251456985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r251470248
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdroidserver/default.nix b/pkgs/development/python-modules/fdroidserver/default.nix
> @@ -1,30 +1,72 @@
> [...]
> +, python-vagrant
> +, pyyaml
> +, qrcode
> +, requests
> +, ruamel_yaml
> +, stdenv }:
>  
>  buildPythonPackage rec {

Do you use it? If so, as an application? If not, what do you think about simply dropping this package from nixpkgs?
