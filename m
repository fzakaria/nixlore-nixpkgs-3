From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certmgr: init at 1.6.1
Date: Fri, 03 Aug 2018 15:30:15 +0000
Message-ID: <44406.rc207583023@nixpkgs.nixlore.dev>
In-Reply-To: <44406.patch.505007471d0a@nixpkgs.nixlore.dev>
References: <44406@nixpkgs.nixlore.dev> <44406.patch.505007471d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44406#discussion_r207583023
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -117,6 +117,8 @@ with pkgs;
>  
>    cmark = callPackage ../development/libraries/cmark { };
>  
> +  certmgr = callPackage ../tools/security/certmgr { };

Can you move this to a more relevant section into `all-packages.nix`? Maybe line 1700. (Not blaming you though, that file is a mess..)
