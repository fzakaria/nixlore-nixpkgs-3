From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fire: init at 0.1.3
Date: Sun, 05 Aug 2018 09:53:39 +0000
Message-ID: <44493.rc207730921@nixpkgs.nixlore.dev>
In-Reply-To: <44493.patch.8757b4aa22df@nixpkgs.nixlore.dev>
References: <44493@nixpkgs.nixlore.dev> <44493.patch.8757b4aa22df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44493#discussion_r207730921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17597,6 +17597,8 @@ EOF
>  
>    simpy = callPackage ../development/python-modules/simpy { };
>  
> +  fire = callPackage ../development/python-modules/fire { };

This file should be ordered alphabetically.
