From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jira: fix build
Date: Sun, 03 Jun 2018 19:49:35 +0000
Message-ID: <41419.rc192600478@nixpkgs.nixlore.dev>
In-Reply-To: <41419.rc192600199@nixpkgs.nixlore.dev>
References: <41419@nixpkgs.nixlore.dev> <41419.rc192600199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41419#discussion_r192600478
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

... it's a lot easier to find this stuff in other people's code than in your own :smile:
