From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: Init at 2.3.0
Date: Wed, 07 Feb 2018 20:01:10 +0000
Message-ID: <34647.rc166738261@nixpkgs.nixlore.dev>
In-Reply-To: <34647.rc166221269@nixpkgs.nixlore.dev>
References: <34647@nixpkgs.nixlore.dev> <34647.rc166221269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34647#discussion_r166738261
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14941,6 +14941,72 @@ in {
> [...]
> +      ${python.interpreter} -m pytest
> +    '';
> +
> +    meta = {
> +      description = ".Net and Mono integration for Python";
> +      homepage = https://pythonnet.github.io;
> +      license = licenses.mit;
> +    };

Done
