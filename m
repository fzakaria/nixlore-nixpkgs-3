From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-cooler: Remove
Date: Tue, 14 Jan 2020 19:14:33 +0000
Message-ID: <77690.rc366522968@nixpkgs.nixlore.dev>
In-Reply-To: <77690.patch.29bb16a9cd00@nixpkgs.nixlore.dev>
References: <77690@nixpkgs.nixlore.dev> <77690.patch.29bb16a9cd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77690#discussion_r366522968
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21994,8 +21994,6 @@ in
>      pythonPackages = python3Packages;
>    };
>  
> -  way-cooler = callPackage ../applications/window-managers/way-cooler {};

I'd like to have an error message explaining the removal here with `way-cooler = throw "..."`
