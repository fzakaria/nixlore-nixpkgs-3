From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matrix-client: 0.2.0 -> 0.3.2
Date: Tue, 03 Jul 2018 14:49:36 +0000
Message-ID: <42915.rc199836025@nixpkgs.nixlore.dev>
In-Reply-To: <42915.patch.705e11de2ce3@nixpkgs.nixlore.dev>
References: <42915@nixpkgs.nixlore.dev> <42915.patch.705e11de2ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42915#discussion_r199836025
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-client/default.nix b/pkgs/development/python-modules/matrix-client/default.nix
> @@ -2,19 +2,19 @@
>  , buildPythonPackage
>  , fetchPypi
>  , requests
> -, tox, pytest, flake8, responses
> +, flake8, pytest, pytestrunner, responses, tox

I'm pretty sure `tox` isn't needed.
