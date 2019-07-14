From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Sun, 14 Jul 2019 07:47:29 +0000
Message-ID: <64551.rc303231824@nixpkgs.nixlore.dev>
In-Reply-To: <64551.patch.141459887557@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev> <64551.patch.141459887557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#discussion_r303231824
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12705,6 +12707,10 @@ in
>  
>    proj = callPackage ../development/libraries/proj { };
>  
> +  proj_5_2 = callPackage ../development/libraries/proj/5.2.nix { };

proj_5
