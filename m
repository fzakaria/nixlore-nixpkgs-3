From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Fri, 16 Aug 2019 17:13:57 +0000
Message-ID: <66645.rc314811683@nixpkgs.nixlore.dev>
In-Reply-To: <66645.rc314394313@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.rc314394313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r314811683
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1600,6 +1600,8 @@ in {
>  
>    dugong = callPackage ../development/python-modules/dugong {};
>  
> +  easysnmp = callPackage ../development/python-modules/easysnmp {};

if there's ever a package added to python-modules with those names, then it will break.
