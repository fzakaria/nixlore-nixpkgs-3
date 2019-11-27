From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipympl: init at 0.3.3
Date: Wed, 27 Nov 2019 18:25:50 +0000
Message-ID: <74344.rc351439321@nixpkgs.nixlore.dev>
In-Reply-To: <74344.patch.3d0ba8b7f9dc@nixpkgs.nixlore.dev>
References: <74344@nixpkgs.nixlore.dev> <74344.patch.3d0ba8b7f9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74344#discussion_r351439321
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipympl/default.nix b/pkgs/development/python-modules/ipympl/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi, ipywidgets, matplotlib }:
> +
> +buildPythonPackage rec {
> +
> +  pname = "ipympl";
> +  version = "0.3.3";

```suggestion
  version = "0.3.3";

```
