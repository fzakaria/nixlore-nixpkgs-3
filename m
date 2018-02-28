From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Wed, 28 Feb 2018 07:15:01 +0000
Message-ID: <36108.rc171158685@nixpkgs.nixlore.dev>
In-Reply-To: <36108.r99961046@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.r99961046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171158685
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appdaemon/default.nix b/pkgs/development/python-modules/appdaemon/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, aiohttp, aiohttp-jinja2, astral, async, bcrypt, configparser, daemonize
> +, feedparser, iso8601, jinja2, pyyaml, requests, sseclient
> +, voluptuous, websocket-client, yarl }:
> +
> +buildPythonPackage rec {
> +  pname = "appdaemon";
> +  version = "3.0.0b3";

Do you intentionally use a beta version?
