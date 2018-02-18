From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] init: Pebble sdk at 4.5
Date: Sun, 18 Feb 2018 09:06:08 +0000
Message-ID: <35083.rc168944298@nixpkgs.nixlore.dev>
In-Reply-To: <35083.patch.c553106020a6@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev> <35083.patch.c553106020a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083#discussion_r168944298
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
> @@ -0,0 +1,59 @@
> [...]
> +      homepage = "";
> +      license = licenses.mit;
> +      description = "Library for communicating with pebbles over pebble protocol";
> +    };
> +  };
> +
> +  pypkjs = python27Packages.buildPythonPackage {
> +    name = "pypkjs-1.0.6";

No `name`. Specify `pname` and `version` instead.
