From: "nalimilan" <nalimilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 09:02:22 +0000
Message-ID: <41499.rc193341458@nixpkgs.nixlore.dev>
In-Reply-To: <41499.r126287247@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev> <41499.r126287247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#discussion_r193341458
X-GitHub-Login: nalimilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/0.7.nix b/pkgs/development/compilers/julia/0.7.nix
> @@ -0,0 +1,200 @@
> [...]
> +      "USE_SYSTEM_MPFR=1"
> +      "USE_SYSTEM_OPENLIBM=1"
> +      "USE_SYSTEM_OPENSPECFUN=1"
> +      "USE_SYSTEM_PATCHELF=1"
> +      "USE_SYSTEM_PCRE=1"
> +      "PCRE_CONFIG=${pcre2.dev}/bin/pcre2-config"
> +      "PCRE_INCL_PATH=${pcre2.dev}/include/pcre2.h"
> +      "USE_SYSTEM_READLINE=1"

This option has been removed in 0.7.
