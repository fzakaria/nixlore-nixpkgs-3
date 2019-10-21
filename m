From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sphinxcontrib-applehelp: init at 1.0.1
Date: Mon, 21 Oct 2019 23:10:52 +0000
Message-ID: <71591.rc337279490@nixpkgs.nixlore.dev>
In-Reply-To: <71591.patch.a37d4e6290c2@nixpkgs.nixlore.dev>
References: <71591@nixpkgs.nixlore.dev> <71591.patch.a37d4e6290c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71591#discussion_r337279490
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-applehelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-applehelp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.0.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "edaa0ab2b2bc74403149cb0209d6775c96de797dfd5b5e2a71981309efab3897";
> +  };
> +
> +  propagatedBuildInputs = [  ];

just remove, if not needed
```suggestion
```
