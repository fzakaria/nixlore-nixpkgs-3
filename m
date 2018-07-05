From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termtosvg: init at 0.3.0
Date: Thu, 05 Jul 2018 21:43:39 +0000
Message-ID: <43069.rc200498331@nixpkgs.nixlore.dev>
In-Reply-To: <43069@nixpkgs.nixlore.dev>
References: <43069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43069#discussion_r200498331
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/termtosvg/default.nix b/pkgs/development/python-modules/termtosvg/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, svgwrite, pyte, mock, unittest2, isPy3k }:
> +
> +buildPythonPackage rec {

Since it's a standalone app, `buildPythonApplication` fits better.
