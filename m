From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certmgr: init at 1.6.1
Date: Fri, 03 Aug 2018 15:40:47 +0000
Message-ID: <44406.rc207586345@nixpkgs.nixlore.dev>
In-Reply-To: <44406.rc207583023@nixpkgs.nixlore.dev>
References: <44406@nixpkgs.nixlore.dev> <44406.rc207583023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44406#discussion_r207586345
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -117,6 +117,8 @@ with pkgs;
>  
>    cmark = callPackage ../development/libraries/cmark { };
>  
> +  certmgr = callPackage ../tools/security/certmgr { };

Thanks. Done now. Yeah, would have been slightly better if it was just a single big sorted list.
