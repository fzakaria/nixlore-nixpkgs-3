From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Sat, 08 Sep 2018 12:44:04 +0000
Message-ID: <45644.rc216129624@nixpkgs.nixlore.dev>
In-Reply-To: <45644.rc213720084@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.rc213720084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r216129624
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

So I should rename `backports_shutil_which` to `backports-shutil-which`, right?
