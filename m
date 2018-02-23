From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add autokey application
Date: Fri, 23 Feb 2018 12:17:13 +0000
Message-ID: <35392.rc170237499@nixpkgs.nixlore.dev>
In-Reply-To: <35392.patch.faf0faab9dc6@nixpkgs.nixlore.dev>
References: <35392@nixpkgs.nixlore.dev> <35392.patch.faf0faab9dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35392#discussion_r170237499
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -598,6 +598,8 @@ with pkgs;
>  
>    autorevision = callPackage ../tools/misc/autorevision { };
>  
> +  autokey = callPackage ../tools/x11/autokey { };

Looks like it should be `X11` not `x11`.
