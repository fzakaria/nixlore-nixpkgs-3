From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cligh : init at 0.3, pyGithub : init at 1.32, python-jose : init at 1.3.2
Date: Wed, 15 Mar 2017 14:26:42 +0000
Message-ID: <23914.rc106178254@nixpkgs.nixlore.dev>
In-Reply-To: <23914.rc106172076@nixpkgs.nixlore.dev>
References: <23914@nixpkgs.nixlore.dev> <23914.rc106172076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23914#discussion_r106178254
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyGithub/default.nix b/pkgs/development/python-modules/pyGithub/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub
> +, cacert
> +, buildPythonPackage, python-jose }:
> +
> +buildPythonPackage rec {
> +  name = "pyGithub-${version}";

You're right. It is now capitalized.
