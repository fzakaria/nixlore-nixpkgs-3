From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Thu, 30 Aug 2018 07:14:11 +0000
Message-ID: <45644.rc213924837@nixpkgs.nixlore.dev>
In-Reply-To: <45644.rc213720084@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.rc213720084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r213924837
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -437,6 +439,8 @@ in {
>  
>    pymatgen = callPackage ../development/python-modules/pymatgen { };
>  
> +  PyMsgBox = callPackage ../development/python-modules/PyMsgBox { };

How about a policy to have both the PyPI name and a lowercase alias?
