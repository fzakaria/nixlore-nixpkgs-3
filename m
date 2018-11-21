From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termonad: Add wrapper
Date: Wed, 21 Nov 2018 13:10:24 +0000
Message-ID: <50810.rc235380250@nixpkgs.nixlore.dev>
In-Reply-To: <50810.rc234852513@nixpkgs.nixlore.dev>
References: <50810@nixpkgs.nixlore.dev> <50810.rc234852513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50810#discussion_r235380250
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6483,6 +6483,11 @@ with pkgs;
>  
>    rush = callPackage ../shells/rush { };
>  
> +  termonad = callPackage ../shells/termonad {

I'll rename it and then I think we should be good to go
