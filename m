From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Thu, 22 Feb 2018 23:03:32 +0000
Message-ID: <34296.rc170121407@nixpkgs.nixlore.dev>
In-Reply-To: <34296.patch.6d09fbfcf4a7@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.patch.6d09fbfcf4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r170121407
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      url = "mirror://pypi/m/misaka/${name}.tar.gz";
> +      sha256 = "05rmjxlfhghj90m1kc55lx3z8igabw5y8wmly66p3hphdy4f95v1";
> +    };
> +    propagatedBuildInputs = [ ];
> +  });
> +
> +in buildPythonApplication rec {
> +  name = "isso-${version}";

`pname`
