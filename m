From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-rss: init at 0.2.4
Date: Sun, 10 Feb 2019 22:16:34 +0000
Message-ID: <55534.rc255358807@nixpkgs.nixlore.dev>
In-Reply-To: <55534.rc255356387@nixpkgs.nixlore.dev>
References: <55534@nixpkgs.nixlore.dev> <55534.rc255356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55534#discussion_r255358807
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailman-rss/default.nix b/pkgs/development/python-modules/mailman-rss/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, dateutil, future, requests, beautifulsoup4 }:

What do you mean? I kinda dislike packaging something I won't be using/testing, especially if I maintain it. Additionally, I'm not used to python things.

I think I understand that pypi packages are configurable, and that this package can be installed "with twitter functionality", right? How would this be done "the right way for python packages" in Nixpkgs?
