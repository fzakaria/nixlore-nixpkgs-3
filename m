From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkcrontab: init at 1.7
Date: Fri, 23 Feb 2018 03:06:34 +0000
Message-ID: <35347.rc170156889@nixpkgs.nixlore.dev>
In-Reply-To: <35347@nixpkgs.nixlore.dev>
References: <35347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35347#discussion_r170156889
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chkcrontab/default.nix b/pkgs/development/python-modules/chkcrontab/default.nix
> @@ -0,0 +1,18 @@
> +{ buildPythonPackage, stdenv, fetchPypi }:
> +
> +buildPythonPackage rec {

`buildPythonApplication`
