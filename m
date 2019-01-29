From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scikit-build: init at 0.8.1
Date: Tue, 29 Jan 2019 16:47:23 +0000
Message-ID: <54890.rc251919141@nixpkgs.nixlore.dev>
In-Reply-To: <54890.rc251895972@nixpkgs.nixlore.dev>
References: <54890@nixpkgs.nixlore.dev> <54890.rc251895972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54890#discussion_r251919141
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build/default.nix b/pkgs/development/python-modules/scikit-build/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  
> +  # Unable to find pytest-runner, so disabled.
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = http://scikit-build.org/;
> +    description = "Improved build system generator for CPython C/C++/Fortran/Cython extensions.";
> +    license = lib.licenses.mit;

Wow, good catch.
