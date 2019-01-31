From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-logstash: init at 0.4.6
Date: Thu, 31 Jan 2019 09:22:38 +0000
Message-ID: <54975.rc252588033@nixpkgs.nixlore.dev>
In-Reply-To: <54975.rc252584153@nixpkgs.nixlore.dev>
References: <54975@nixpkgs.nixlore.dev> <54975.rc252584153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54975#discussion_r252588033
X-GitHub-Login: peterromfeldhk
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

it was in the example.. and i am not sure how to test if pypy is working
