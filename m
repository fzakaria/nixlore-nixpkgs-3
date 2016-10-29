From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reno: init at 1.8.0
Date: Sat, 29 Oct 2016 12:06:50 +0000
Message-ID: <19866.rc85639232@nixpkgs.nixlore.dev>
In-Reply-To: <19866.rc85277370@nixpkgs.nixlore.dev>
References: <19866@nixpkgs.nixlore.dev> <19866.rc85277370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19866#discussion_r85639232
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6312,6 +6312,8 @@ in
>  
>    redo = callPackage ../development/tools/build-managers/redo { };
>  
> +  reno = pythonPackages.reno;

yep, unfortunately apps still end up in there. But the docs state what should be where.
