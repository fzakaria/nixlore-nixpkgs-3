From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Sun, 17 Nov 2019 11:38:11 +0000
Message-ID: <73496.rc347131421@nixpkgs.nixlore.dev>
In-Reply-To: <73496.patch.3b9162b22fdb@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev> <73496.patch.3b9162b22fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#discussion_r347131421
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/nixos_test_driver/doc/conf.py b/nixos/lib/test-driver/nixos_test_driver/doc/conf.py
> @@ -0,0 +1,178 @@
> [...]
> +    # Additional stuff for the LaTeX preamble.
> +    #
> +    # 'preamble': '',
> +
> +    # Latex figure (float) alignment
> +    #
> +    # 'figure_align': 'htbp',
> +}

All the comments are from (automatically generated) template configs, right?

I suggest to remove all the unneeded outcommented hints and documentation as it will probably outdate anyway.
