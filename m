From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Tue, 29 Jan 2019 22:22:25 +0000
Message-ID: <54813.rc252042952@nixpkgs.nixlore.dev>
In-Reply-To: <54813.patch.98ff153a958b@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.patch.98ff153a958b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r252042952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docker-py/default.nix b/pkgs/development/python-modules/docker-py/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildPythonPackage, fetchPypi, six, requests, websocket_client, docker_pycreds, flake8,
> +  pytestcov, pytest, mock, coverage }:

Either add these to `checkInputs` or remove 'em here. I'd prefer the former.
