From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flake8: 0.9.1 -> 1.0.0
Date: Fri, 30 Mar 2018 15:26:22 +0000
Message-ID: <37971.rc178311521@nixpkgs.nixlore.dev>
In-Reply-To: <37971.patch.aef19009235a@nixpkgs.nixlore.dev>
References: <37971@nixpkgs.nixlore.dev> <37971.patch.aef19009235a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37971#discussion_r178311521
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flake8/default.nix b/pkgs/development/python-modules/pytest-flake8/default.nix
> @@ -3,7 +3,7 @@
>  buildPythonPackage rec {
>    name = "${pname}-${version}";

Please drop this line.
