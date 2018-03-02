From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Py junos eznc
Date: Fri, 02 Mar 2018 20:00:04 +0000
Message-ID: <36215.rc171948939@nixpkgs.nixlore.dev>
In-Reply-To: <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
References: <36215@nixpkgs.nixlore.dev> <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36215#discussion_r171948939
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -452,6 +452,12 @@ in {
>  
>    python-sybase = callPackage ../development/python-modules/sybase {};
>  
> +  scp = callPackage ../development/python-modules/scp {};
> +
> +  ncclient = callPackage ../development/python-modules/ncclient {};
> +
> +  junos-eznc = callPackage ../development/python-modules/junos-eznc {};

The attributes in `python-packages.nix` should be ordered alphabetically.
