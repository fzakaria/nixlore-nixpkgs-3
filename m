From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons: 3.0.2 -> 3.0.3
Date: Wed, 09 Jan 2019 12:37:45 +0000
Message-ID: <53685.rc246366496@nixpkgs.nixlore.dev>
In-Reply-To: <53685.patch.e69d494033d9@nixpkgs.nixlore.dev>
References: <53685@nixpkgs.nixlore.dev> <53685.patch.e69d494033d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53685#discussion_r246366496
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9040,7 +9040,7 @@ in
>    selendroid = callPackage ../development/tools/selenium/selendroid { };
>  
>    sconsPackages = callPackage ../development/tools/build-managers/scons { };
> -  scons = sconsPackages.scons_3_0_2;
> +  scons = sconsPackages.scons_3_0_3;

Could you please keep the current default and simply add the new version?
