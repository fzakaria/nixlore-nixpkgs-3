From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Tue, 04 Feb 2020 00:01:28 +0000
Message-ID: <74091.rc374409801@nixpkgs.nixlore.dev>
In-Reply-To: <74091.rc374331464@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.rc374331464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r374409801
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/querystring_parser/default.nix b/pkgs/development/python-modules/querystring_parser/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, buildPythonPackage, fetchPypi, python
> +, six
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "querystring_parser";
> +  version = "1.2.4";

done and pushed!
