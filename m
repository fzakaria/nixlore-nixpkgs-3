From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Tue, 25 Feb 2020 01:52:18 +0000
Message-ID: <80808.rc383617357@nixpkgs.nixlore.dev>
In-Reply-To: <80808.rc383119004@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev> <80808.rc383119004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#discussion_r383617357
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lazr-restfulclient/default.nix b/pkgs/development/python-modules/lazr-restfulclient/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchPypi, distro, httplib2, oauthlib, setuptools, six, wadllib }:
> +
> +buildPythonPackage rec {
> +  pname = "lazr.restfulclient";
> +  version = "0.14.3";

Fixed, thanks!
