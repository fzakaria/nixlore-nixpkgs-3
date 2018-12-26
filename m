From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pyro
Date: Wed, 26 Dec 2018 19:17:40 +0000
Message-ID: <52936.rc244037428@nixpkgs.nixlore.dev>
In-Reply-To: <52936.rc244033026@nixpkgs.nixlore.dev>
References: <52936@nixpkgs.nixlore.dev> <52936.rc244033026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52936#discussion_r244037428
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opt-einsum/default.nix b/pkgs/development/python-modules/opt-einsum/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    numpy
> +  ];
> +
> +  meta = {
> +    description = "Optimizing NumPy's einsum function with order optimization and GPU support.";
> +    homepage = http://optimized-einsum.readthedocs.io;
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

No reason other than copy-paste. Removed.
