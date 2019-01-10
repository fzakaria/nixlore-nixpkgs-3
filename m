From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nipype: 1.1.5 -> 1.1.7
Date: Thu, 10 Jan 2019 12:35:34 +0000
Message-ID: <53254.rc246741956@nixpkgs.nixlore.dev>
In-Reply-To: <53254.rc246365554@nixpkgs.nixlore.dev>
References: <53254@nixpkgs.nixlore.dev> <53254.rc246365554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53254#discussion_r246741956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nipype/neurdflib.nix b/pkgs/development/python-modules/nipype/neurdflib.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # Python 2 syntax
> +  # Failing doctest
> +  doCheck = false;
> +
> +  checkPhase = ''
> +    ${python.interpreter} run_tests.py
> +  '';
> +}

Someone might still be interested in e.g. the license, e.g. to block software with a certain license.
