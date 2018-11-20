From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termonad: Add wrapper
Date: Tue, 20 Nov 2018 14:21:02 +0000
Message-ID: <50810.rc235020046@nixpkgs.nixlore.dev>
In-Reply-To: <50810.rc234852513@nixpkgs.nixlore.dev>
References: <50810@nixpkgs.nixlore.dev> <50810.rc234852513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50810#discussion_r235020046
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

I'll move it.
I figured if you wanted "termonad-without-packages", you could just grab it from "haskellPackages", so no need to suffix it.
