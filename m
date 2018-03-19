From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 12:37:54 +0000
Message-ID: <37372.rc175419431@nixpkgs.nixlore.dev>
In-Reply-To: <37372.rc175418178@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.rc175418178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175419431
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyutilib/default.nix b/pkgs/development/python-modules/pyutilib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    homepage    = "https://github.com/PyUtilib/pyutilib";
> +    description = ''
> +      The PyUtilib project supports a collection of Python utilities, including
> +      a well-developed component architecture and extensions to the PyUnit testing
> +      framework.
> +    '';
> +    license     = licenses.bsdOriginal;
> +    maintainers = with maintainers; [ ericsagnes ];

No need to set `platforms` when using `buildPython*`. It is set to the appropriate platforms by default.
