From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reuse: 0.3.4 -> 0.4.1
Date: Fri, 09 Aug 2019 18:27:12 +0000
Message-ID: <66372.rc312599328@nixpkgs.nixlore.dev>
In-Reply-To: <66372.patch.a5180b1017ae@nixpkgs.nixlore.dev>
References: <66372@nixpkgs.nixlore.dev> <66372.patch.a5180b1017ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66372#discussion_r312599328
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1491,6 +1491,8 @@ in {
>  
>    boltztrap2 = callPackage ../development/python-modules/boltztrap2 { };
>  
> +  boolean-py = callPackage ../development/python-modules/boolean-py { };

Can you please split the new packages into separate commits?
