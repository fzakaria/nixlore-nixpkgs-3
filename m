From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python docs: add an example for a virtualenv and pip through nix-shell
Date: Thu, 12 Jan 2017 16:09:56 +0000
Message-ID: <21837.rc95824926@nixpkgs.nixlore.dev>
In-Reply-To: <21837.patch.58613a7eedb9@nixpkgs.nixlore.dev>
References: <21837@nixpkgs.nixlore.dev> <21837.patch.58613a7eedb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21837#discussion_r95824926
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -804,6 +804,43 @@ If you want to create a Python environment for development, then the recommended
> [...]
> +    libxml2
> +    libxslt
> +    libzip
> +    python27Full
> +    python27Packages.virtualenv
> +    python27Packages.pip
> +    stdenv
> +    zlib ];

what's the purpose of all these packages? Are some hard dependencies, or are they just examples of packages?
