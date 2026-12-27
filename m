From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: fix build with flit-core 4, enable tests
Date: Sun, 27 Dec 2026 03:11:14 +0000
Message-ID: <607451.rc5064215508@nixpkgs.nixlore.dev>
In-Reply-To: <607451.rc5062820859@nixpkgs.nixlore.dev>
References: <607451@nixpkgs.nixlore.dev> <607451.rc5062820859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607451#discussion_r5064215508
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rivalcfg/package.nix b/pkgs/by-name/ri/rivalcfg/package.nix
> @@ -16,7 +16,7 @@ python3Packages.buildPythonPackage rec {
>      sha256 = "sha256-MUbt8beVG6UjpLFqxGC8nTaSswvHN3PJ/jE28BBL8bs=";
>    };
>  
> -  build-system = with python3Packages; [ flit-core ];
> +  build-system = with python3Packages; [ flit-core_3 ];

Oh nice, that was merged. done, thanks!
