From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove `pythonPackages.flask_cache`
Date: Tue, 17 Jul 2018 22:26:13 +0000
Message-ID: <43693.rc203201260@nixpkgs.nixlore.dev>
In-Reply-To: <43693.patch.1e454c5045b3@nixpkgs.nixlore.dev>
References: <43693@nixpkgs.nixlore.dev> <43693.patch.1e454c5045b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43693#discussion_r203201260
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-api/default.nix b/pkgs/development/python-modules/graphite-api/default.nix
> @@ -0,0 +1,40 @@
> +{ buildPythonPackage, fetchFromGitHub, lib, flask, flask-caching, cairocffi, pyparsing, pytz, pyyaml
> +, raven, six, structlog, tzlocal, nose, mock, cairo, isPyPy
> +}:
> +
> +buildPythonPackage rec {
> +  name = "graphite-api-1.0.1";

`pname`, `version`
