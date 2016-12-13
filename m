From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: add 0.17.1
Date: Tue, 13 Dec 2016 13:06:27 +0000
Message-ID: <21066.rc92164209@nixpkgs.nixlore.dev>
In-Reply-To: <21066.rc91866102@nixpkgs.nixlore.dev>
References: <21066@nixpkgs.nixlore.dev> <21066.rc91866102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21066#discussion_r92164209
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2271,11 +2271,12 @@ in
>  
>    ised = callPackage ../tools/misc/ised {};
>  
> -  isl = isl_0_15;
> +  isl = isl_0_17;
>    isl_0_11 = callPackage ../development/libraries/isl/0.11.1.nix { };
>    isl_0_12 = callPackage ../development/libraries/isl/0.12.2.nix { };

GCC and LLVM are the main users, and particular compiler versions need particular isl versions IIRC.  Still, it's possible some of those isn't needed anymore.
