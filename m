From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Tue, 29 Aug 2017 07:55:50 +0000
Message-ID: <28428.rc135717987@nixpkgs.nixlore.dev>
In-Reply-To: <28428.patch.1951e8f9169a@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.patch.1951e8f9169a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r135717987
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, pythonPackages }:
> +
> +pythonPackages.buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +  pname = "blessed";
> +  version = "1.14.2";
> +
> +  src = fetchurl {

fetchPypi
