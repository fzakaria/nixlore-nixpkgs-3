From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pythonPackages.nipype: 0.10.0 -> 0.14.0
Date: Tue, 16 Jan 2018 13:33:02 +0000
Message-ID: <33916.rc161756757@nixpkgs.nixlore.dev>
In-Reply-To: <33916.rc161717788@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev> <33916.rc161717788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916#discussion_r161756757
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xvfbwrapper/default.nix b/pkgs/development/python-modules/xvfbwrapper/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, xorgserver
> +}:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

Not sure what you mean sorry. There should be no name attr? https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.md recommends this
