From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pythonparser: init at 1.3
Date: Tue, 29 Jan 2019 21:00:34 +0000
Message-ID: <54231.rc252015148@nixpkgs.nixlore.dev>
In-Reply-To: <54231.rc251197254@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev> <54231.rc251197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231#discussion_r252015148
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -692,6 +692,8 @@ in {
>  
>    python-utils = callPackage ../development/python-modules/python-utils { };
>  
> +  pythonparser = disabledIf (pythonAtLeast "3.7") (callPackage ../development/python-modules/pythonparser { });

right, ok
