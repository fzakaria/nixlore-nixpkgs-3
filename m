From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: init at 0.8.0
Date: Sat, 18 Mar 2017 17:36:09 +0000
Message-ID: <23283.rc106786424@nixpkgs.nixlore.dev>
In-Reply-To: <23283.patch.0904cf034cda@nixpkgs.nixlore.dev>
References: <23283@nixpkgs.nixlore.dev> <23283.patch.0904cf034cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23283#discussion_r106786424
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18901,6 +18901,8 @@ in {
>       };
>    };
>  
> +  proselint = callPackage ../tools/text/proselint { };

@7c6f434c thanks for checking old PR's.

@alibabzo if this is an application, then it shouldn't be called via `python-packages.nix` but directly from `all-packages.nix`.
