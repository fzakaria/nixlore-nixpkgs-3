From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 12:38:50 +0000
Message-ID: <37372.rc175419638@nixpkgs.nixlore.dev>
In-Reply-To: <37372.patch.13b8cab25143@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.patch.13b8cab25143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175419638
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyutilib/default.nix b/pkgs/development/python-modules/pyutilib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage    = "https://github.com/PyUtilib/pyutilib";
> +    description = ''
> +      The PyUtilib project supports a collection of Python utilities, including
> +      a well-developed component architecture and extensions to the PyUnit testing
> +      framework.
> +    '';

`description` should be a single line. There is also `longDescription`, which is optional however.
See https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
