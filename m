From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 12:59:36 +0000
Message-ID: <37372.rc175424851@nixpkgs.nixlore.dev>
In-Reply-To: <37372.rc175419695@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.rc175419695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175424851
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyutilib/default.nix b/pkgs/development/python-modules/pyutilib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchPypi
> +, nose
> +, six
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "PyUtilib";
> +  name = "${pname}-${version}";

What do you mean?
