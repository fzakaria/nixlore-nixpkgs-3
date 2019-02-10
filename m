From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-rss: init at 0.2.4
Date: Sun, 10 Feb 2019 21:21:08 +0000
Message-ID: <55534.rc255356387@nixpkgs.nixlore.dev>
In-Reply-To: <55534.patch.255d4af16241@nixpkgs.nixlore.dev>
References: <55534@nixpkgs.nixlore.dev> <55534.patch.255d4af16241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55534#discussion_r255356387
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailman-rss/default.nix b/pkgs/development/python-modules/mailman-rss/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, dateutil, future, requests, beautifulsoup4 }:

I think we have `python-twitter` packaged so we should provide a `twitter` option.

Preferring the option name `twitter` because https://github.com/kyamagu/mailman-rss#install
