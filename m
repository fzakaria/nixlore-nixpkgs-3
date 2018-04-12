From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cysignals init
Date: Thu, 12 Apr 2018 05:48:04 +0000
Message-ID: <38781.rc180970561@nixpkgs.nixlore.dev>
In-Reply-To: <38781.patch.1ea9ea36846b@nixpkgs.nixlore.dev>
References: <38781@nixpkgs.nixlore.dev> <38781.patch.1ea9ea36846b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38781#discussion_r180970561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cysignals/default.nix b/pkgs/development/python-modules/cysignals/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Interrupt and signal handling for Cython";
> +    homepage = https://github.com/sagemath/cysignals/;
> +    maintainers = with lib.maintainers; [ timokau ];
> +    license = lib.licenses.lgpl3Plus;
> +    platforms = lib.platforms.all;

This is set automatically by `buildPython*`.
