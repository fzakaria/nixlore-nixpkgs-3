From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `python3Packages.ckcc-protocol` package, and list it as a dependency for `electrum`.
Date: Sun, 27 Oct 2019 17:09:28 +0000
Message-ID: <66516.rc339353498@nixpkgs.nixlore.dev>
In-Reply-To: <66516.rc339350355@nixpkgs.nixlore.dev>
References: <66516@nixpkgs.nixlore.dev> <66516.rc339350355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66516#discussion_r339353498
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckcc-protocol/default.nix b/pkgs/development/python-modules/ckcc-protocol/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "1mbs9l8qycy50j5lq6az7l5d8i40nb0vmlyhcyax298qp6c1r1gh";
> +  };
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  disabled = ! pythonAtLeast "3.6";

Thanks, good suggestion. Done.
