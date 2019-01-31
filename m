From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-logstash: init at 0.4.6
Date: Thu, 31 Jan 2019 09:10:06 +0000
Message-ID: <54975.rc252584153@nixpkgs.nixlore.dev>
In-Reply-To: <54975.patch.fedc7d09cd77@nixpkgs.nixlore.dev>
References: <54975@nixpkgs.nixlore.dev> <54975.patch.fedc7d09cd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54975#discussion_r252584153
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-logstash/default.nix b/pkgs/development/python-modules/python-logstash/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, buildPythonPackage, isPyPy, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "python-logstash";
> +  version = "0.4.6";
> +
> +  disabled = isPyPy;

Do you set this for a reason?
