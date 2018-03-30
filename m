From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flake8: 0.9.1 -> 1.0.0
Date: Fri, 30 Mar 2018 16:36:43 +0000
Message-ID: <37971.rc178323900@nixpkgs.nixlore.dev>
In-Reply-To: <37971.rc178311860@nixpkgs.nixlore.dev>
References: <37971@nixpkgs.nixlore.dev> <37971.rc178311860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37971#discussion_r178323900
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flake8/default.nix b/pkgs/development/python-modules/pytest-flake8/default.nix
> @@ -3,7 +3,7 @@
>  buildPythonPackage rec {
>    name = "${pname}-${version}";
>    pname = "pytest-flake8";
> -  version = "0.9.1";
> +  version = "1.0.0";
>  
>    # although pytest is a runtime dependency, do not add it as
>    # propagatedBuildInputs in order to allow packages depend on another version

In case of `pytest` it is not just for applications, but also for libraries. Certain libraries may request a certain `pytest` version.
