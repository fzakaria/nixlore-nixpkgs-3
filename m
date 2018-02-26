From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 13:29:24 +0000
Message-ID: <35668.rc170590271@nixpkgs.nixlore.dev>
In-Reply-To: <35668.patch.95d59d42332f@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev> <35668.patch.95d59d42332f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#discussion_r170590271
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kubernetes/default.nix b/pkgs/development/python-modules/kubernetes/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ipaddress, websocket_client, urllib3, pyyaml, requests_oauthlib, python-dateutil, google_auth,
> +  isort, pytest, coverage, mock, sphinx, autopep8, pep8, codecov, recommonmark, nose }:
> +
> +buildPythonPackage rec {
> +  pname = "kubernetes";
> +  version = "5.0.0";
> +
> +  patchPhase = ''

`prePatch`
