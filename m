From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Tue, 09 Jan 2018 11:56:25 +0000
Message-ID: <32760.rc160387313@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.05ff56167f36@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.05ff56167f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r160387313
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
> @@ -0,0 +1,25 @@
> +{ pythonPackages, fetchPypi , python , stdenv }:
> +
> +pythonPackages.buildPythonPackage rec {
> +  pname = "pylibgen";
> +  version = "1.3.0";
> +  name = "${pname}-${version}";

no `name`
