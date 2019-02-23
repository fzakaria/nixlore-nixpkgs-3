From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sparse: init at 0.6.0
Date: Sat, 23 Feb 2019 03:13:54 +0000
Message-ID: <56057.rc259563041@nixpkgs.nixlore.dev>
In-Reply-To: <56057.rc258665227@nixpkgs.nixlore.dev>
References: <56057@nixpkgs.nixlore.dev> <56057.rc258665227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56057#discussion_r259563041
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -305,7 +305,7 @@ in {
>    cdecimal = callPackage ../development/python-modules/cdecimal { };
>  
>    cfn-flip = callPackage ../development/python-modules/cfn-flip { };
> - 
> +

Fixed.
