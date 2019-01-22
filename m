From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: 3.2.4 -> 3.3.2 plus new dependencies
Date: Tue, 22 Jan 2019 13:50:39 +0000
Message-ID: <54466.rc249785757@nixpkgs.nixlore.dev>
In-Reply-To: <54466.patch.4b7600185ca3@nixpkgs.nixlore.dev>
References: <54466@nixpkgs.nixlore.dev> <54466.patch.4b7600185ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54466#discussion_r249785757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5193,6 +5195,8 @@ in {
>  
>    casttube = callPackage ../development/python-modules/casttube { };
>  
> +  aiorpcx = callPackage ../development/python-modules/aiorpcx { };

This has to be moved up.
