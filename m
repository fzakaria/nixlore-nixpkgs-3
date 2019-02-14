From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scikit-build: init at 0.8.1
Date: Thu, 14 Feb 2019 15:00:29 +0000
Message-ID: <54890.rc256868850@nixpkgs.nixlore.dev>
In-Reply-To: <54890.rc256853833@nixpkgs.nixlore.dev>
References: <54890@nixpkgs.nixlore.dev> <54890.rc256853833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54890#discussion_r256868850
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build/default.nix b/pkgs/development/python-modules/scikit-build/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  checkPhase = ''
> +    py.test -k '${disabledTests}'
> +  '';
> +
> +  meta = with lib; {
> +    homepage = http://scikit-build.org/;
> +    description = "Improved build system generator for CPython C/C++/Fortran/Cython extensions";
> +    license = [ licenses.mit license.bsd2 ]; # BSD due to reuses of PyNE code

Not misspelling it would be a good start. Sorry for that. Fixed and forced.
