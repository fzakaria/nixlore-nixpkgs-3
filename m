From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reuse: 0.3.4 -> 0.4.1
Date: Sat, 10 Aug 2019 10:14:53 +0000
Message-ID: <66372.rc312698136@nixpkgs.nixlore.dev>
In-Reply-To: <66372.rc312599328@nixpkgs.nixlore.dev>
References: <66372@nixpkgs.nixlore.dev> <66372.rc312599328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66372#discussion_r312698136
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1491,6 +1491,8 @@ in {
>  
>    boltztrap2 = callPackage ../development/python-modules/boltztrap2 { };
>  
> +  boolean-py = callPackage ../development/python-modules/boolean-py { };

Um, well, yes, I certainly can, even though I’m not quite sure what would be the point, given that those new packages are not particularly useful on their own 🤷‍♂.
