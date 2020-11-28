From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add rusty-tags 3.5.1 release
Date: Sat, 28 Nov 2020 02:07:40 +0000
Message-ID: <62557.rc531822020@nixpkgs.nixlore.dev>
In-Reply-To: <62557.patch.31f119e8b427@nixpkgs.nixlore.dev>
References: <62557@nixpkgs.nixlore.dev> <62557.patch.31f119e8b427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62557#discussion_r531822020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24155,4 +24155,5 @@ in
>  
>    bemenu = callPackage ../applications/misc/bemenu { };
>  
> +  rusty-tags = callPackage ../development/tools/misc/rusty-tags { };

Please don't add packages add the end but in their right categories.
