From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sun, 17 Dec 2017 19:03:48 +0000
Message-ID: <32760.rc157376748@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.05ff56167f36@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.05ff56167f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r157376748
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
> @@ -0,0 +1,26 @@
> +{ python3Packages, fetchPypi , python , stdenv }:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "pylibgen";
> +  version = "1.3.0";
> +  name = "${pname}-${version}";

Same here
