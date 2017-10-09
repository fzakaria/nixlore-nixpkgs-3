From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypcap: init at 1.1.6
Date: Mon, 09 Oct 2017 16:37:43 +0000
Message-ID: <30226.rc143519662@nixpkgs.nixlore.dev>
In-Reply-To: <30226.rc143517732@nixpkgs.nixlore.dev>
References: <30226@nixpkgs.nixlore.dev> <30226.rc143517732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30226#discussion_r143519662
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypcap/default.nix b/pkgs/development/python-modules/pypcap/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi, isPy3k, pythonPackages, pkgs }:

Thanks for your feedback. I applied the requested changes.
