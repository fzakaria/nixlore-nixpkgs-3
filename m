From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:53:59 +0000
Message-ID: <606534.rc5035754586@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.e91481addf01@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.e91481addf01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035754586
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyamplipi/default.nix b/pkgs/development/python-modules/pyamplipi/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  doCheck = false; # no tests in the sdist
> +  pythonImportsCheck = [ "pyamplipi.amplipi" ];
> +
> +  meta = {
> +    description = "Python API for the AmpliPi multi-zone audio controller";
> +    homepage = "https://github.com/brianhealey/pyamplipi";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ tebriel ];

I assumed someone needed to be a maintainer, lmk if you want to own it instead.
