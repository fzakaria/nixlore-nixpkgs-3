From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: add 0.20
Date: Mon, 19 Nov 2018 15:58:35 +0000
Message-ID: <50642.rc234675727@nixpkgs.nixlore.dev>
In-Reply-To: <50642.patch.0e8c8119072e@nixpkgs.nixlore.dev>
References: <50642@nixpkgs.nixlore.dev> <50642.patch.0e8c8119072e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50642#discussion_r234675727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3494,12 +3494,11 @@ with pkgs;
> [...]
>    ised = callPackage ../tools/misc/ised {};
>  
> -  isl = isl_0_17;
> +  isl = isl_0_20;
>    isl_0_11 = callPackage ../development/libraries/isl/0.11.1.nix { };
> -  isl_0_12 = callPackage ../development/libraries/isl/0.12.2.nix { };
>    isl_0_14 = callPackage ../development/libraries/isl/0.14.1.nix { };
> -  isl_0_15 = callPackage ../development/libraries/isl/0.15.0.nix { };

this one too.
