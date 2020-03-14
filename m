From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Sat, 14 Mar 2020 19:53:28 +0000
Message-ID: <82609.rc392614667@nixpkgs.nixlore.dev>
In-Reply-To: <82609.patch.2594b3910c43@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev> <82609.patch.2594b3910c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#discussion_r392614667
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17940,6 +17940,10 @@ in
>  
>    poly = callPackage ../data/fonts/poly { };
>  
> +  polychromatic = callPackage ../applications/misc/polychromatic {

Please use `python3.pkgs.callPackage` to get dependencies from the python3 set.
