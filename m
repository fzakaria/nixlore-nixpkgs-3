From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pythonPackages.nipype: 0.10.0 -> 0.14.0
Date: Tue, 16 Jan 2018 10:36:49 +0000
Message-ID: <33916.rc161717758@nixpkgs.nixlore.dev>
In-Reply-To: <33916.patch.56cd80df11b4@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev> <33916.patch.56cd80df11b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916#discussion_r161717758
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydotplus/default.nix b/pkgs/development/python-modules/pydotplus/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, pyparsing
> +, graphviz
> +}:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

no `name`
