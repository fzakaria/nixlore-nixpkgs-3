From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pybind11: init at 2.2.4
Date: Thu, 07 Feb 2019 12:41:40 +0000
Message-ID: <54888.rc254665314@nixpkgs.nixlore.dev>
In-Reply-To: <54888.patch.57a9594bf1f2@nixpkgs.nixlore.dev>
References: <54888@nixpkgs.nixlore.dev> <54888.patch.57a9594bf1f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54888#discussion_r254665314
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = {
> +    homepage = https://github.com/pybind/pybind11;
> +    description = "Seamless operability between C++11 and Python";
> +    longDescription = ''
> +      Pybind11 is a lightweight header-only library that exposes
> +      C++ types in Python and vice versa, mainly to create Python
> +      bindings of existing C++ code.

Since this package - if I understand it correctly - can only be used in one direction, this shouldn't mention both.
