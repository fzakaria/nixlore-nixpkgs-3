From: "hhm0" <hhm0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdimgtools,perlPackages.DataHexdumper: init at 0.3, init at 3.001
Date: Fri, 15 Feb 2019 03:40:43 +0000
Message-ID: <55615.rc257095994@nixpkgs.nixlore.dev>
In-Reply-To: <55615.rc257095031@nixpkgs.nixlore.dev>
References: <55615@nixpkgs.nixlore.dev> <55615.rc257095031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55615#discussion_r257095994
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10777,6 +10781,10 @@ in
>      inherit (darwin) IOKit;
>    };
>  
> +  libdvdcss12 = callPackage ../development/libraries/libdvdcss/1.2.nix {

Got it, thanks for the review! Hope to see what patching `cdimgtools` to use latest `libdvdcss` involves.
