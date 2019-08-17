From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprof2calltree: move to python-packages
Date: Sat, 17 Aug 2019 11:06:32 +0000
Message-ID: <66712.rc314943619@nixpkgs.nixlore.dev>
In-Reply-To: <66712.rc314920308@nixpkgs.nixlore.dev>
References: <66712@nixpkgs.nixlore.dev> <66712.rc314920308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66712#discussion_r314943619
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9780,7 +9780,7 @@ in
>  
>    pprof = callPackage ../development/tools/profiling/pprof { };
>  
> -  pyprof2calltree = pythonPackages.callPackage ../development/tools/profiling/pyprof2calltree { };
> +  pyprof2calltree = throw "pyprof2calltree can now be found in pythonPackages";

Changed.
