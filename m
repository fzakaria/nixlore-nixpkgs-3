From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pyrseas: init at 0.8.0
Date: Wed, 24 Jan 2018 20:29:47 +0000
Message-ID: <34225.rc163669048@nixpkgs.nixlore.dev>
In-Reply-To: <34225.patch.9da9c6b6fcce@nixpkgs.nixlore.dev>
References: <34225@nixpkgs.nixlore.dev> <34225.patch.9da9c6b6fcce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34225#discussion_r163669048
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pyrseas/default.nix b/pkgs/development/tools/database/pyrseas/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    propagatedBuildInputs = [
> +      python2Packages.psycopg2
> +      python2Packages.pytest
> +    ];
> +  };
> +in
> +
> +python2Packages.buildPythonPackage rec {

Does not it work with python 3? Python 2.7 or higher is listed in the README.
