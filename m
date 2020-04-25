From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sat, 25 Apr 2020 12:22:09 +0000
Message-ID: <85955.rc415051984@nixpkgs.nixlore.dev>
In-Reply-To: <85955.r400388620@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.r400388620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415051984
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2026,6 +2026,8 @@ in
>  
>    marlin-calc = callPackage ../tools/misc/marlin-calc {};
>  
> +  mate-tweak = python3Packages.callPackage ../tools/misc/mate-tweak { };

It suits better at `pkgs/desktop/mate`
