From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jira: fix build
Date: Sun, 03 Jun 2018 19:39:30 +0000
Message-ID: <41419.rc192600199@nixpkgs.nixlore.dev>
In-Reply-To: <41419.patch.11bfd13e3ab2@nixpkgs.nixlore.dev>
References: <41419@nixpkgs.nixlore.dev> <41419.patch.11bfd13e3ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41419#discussion_r192600199
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jira/default.nix b/pkgs/development/python-modules/jira/default.nix
> @@ -1,29 +1,35 @@
>  { lib, buildPythonPackage, fetchPypi, isPy3k
>  , pytest, pytestrunner, pbr, glibcLocales , pytestcov
> -, requests, requests_oauthlib, requests_toolbelt, defusedxml }:
> +, requests, requests_oauthlib, requests_toolbelt, defusedxml
> +, flaky, ipython

I don't see where `flaky` is used below.
