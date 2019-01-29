From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pybind11: init at 2.2.4
Date: Tue, 29 Jan 2019 16:42:36 +0000
Message-ID: <54888.rc251916857@nixpkgs.nixlore.dev>
In-Reply-To: <54888.rc251852779@nixpkgs.nixlore.dev>
References: <54888@nixpkgs.nixlore.dev> <54888.rc251852779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54888#discussion_r251916857
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "2.2.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1kz1z2cg3q901q9spkdhksmcfiskaghzmbb9ivr5mva856yvnak4";
> +  };
> +
> +  doCheck = false;

There is not test suite in the python case.
