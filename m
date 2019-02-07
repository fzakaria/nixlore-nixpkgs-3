From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.notedown: init at 1.5.1
Date: Thu, 07 Feb 2019 19:48:51 +0000
Message-ID: <55284.rc254842435@nixpkgs.nixlore.dev>
In-Reply-To: <55284.patch.d33c0dacf7e9@nixpkgs.nixlore.dev>
References: <55284@nixpkgs.nixlore.dev> <55284.patch.d33c0dacf7e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55284#discussion_r254842435
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-attributes/default.nix b/pkgs/development/python-modules/pandoc-attributes/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    pandocfilters
> +  ];
> +
> +  meta = {
> +    homepage = https://github.com/aaren/pandoc-attributes;
> +    description = "An Attribute class to be used with pandocfilters";
> +    license = stdenv.lib.licenses.bsd2;
> +  };

same as above, any reason you don't want to maintain this package? (otherwise you can set a `maintainers` field in `meta`).
