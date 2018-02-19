From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Mon, 19 Feb 2018 10:51:56 +0000
Message-ID: <35162.rc169041443@nixpkgs.nixlore.dev>
In-Reply-To: <35162.patch.dfcba8a8e752@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev> <35162.patch.dfcba8a8e752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#discussion_r169041443
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.8.0";
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/c/cmd2/${pname}-${version}.tar.gz";
> +    sha256 = "1fmpn3dwc0pyhdi6q877mb8i4vw9p9a0lgmrvsaclfah62grsfjb";
> +  };
> +
> +  # No tests included

On GitHub, there is a tests directory.
