From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 3.2.4 -> 3.3.2 plus new dependencies.
Date: Mon, 21 Jan 2019 13:32:07 +0000
Message-ID: <54417.rc249450613@nixpkgs.nixlore.dev>
In-Reply-To: <54417.patch.35857b74d16c@nixpkgs.nixlore.dev>
References: <54417@nixpkgs.nixlore.dev> <54417.patch.35857b74d16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54417#discussion_r249450613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5193,6 +5195,8 @@ in {
>  
>    casttube = callPackage ../development/python-modules/casttube { };
>  
> +  aiorpcX = callPackage ../development/python-modules/aiorpcX { };

This should be sorted alphabetically - at least to some degree.
