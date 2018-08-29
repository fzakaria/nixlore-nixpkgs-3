From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Wed, 29 Aug 2018 15:15:20 +0000
Message-ID: <45644.rc213720084@nixpkgs.nixlore.dev>
In-Reply-To: <45644.patch.80b64a2e049a@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.patch.80b64a2e049a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r213720084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -437,6 +439,8 @@ in {
>  
>    pymatgen = callPackage ../development/python-modules/pymatgen { };
>  
> +  PyMsgBox = callPackage ../development/python-modules/PyMsgBox { };

I'd prefer using `pymsgbox`, also as dir name.
