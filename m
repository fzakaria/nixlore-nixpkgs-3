From: "o1lo01ol1o" <o1lo01ol1o@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated proj to 6.1.0
Date: Fri, 14 Jun 2019 19:44:05 +0000
Message-ID: <63134.rc293951065@nixpkgs.nixlore.dev>
In-Reply-To: <63134.rc293940989@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev> <63134.rc293940989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134#discussion_r293951065
X-GitHub-Login: o1lo01ol1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12644,8 +12644,12 @@ in
> [...]
>    prison = callPackage ../development/libraries/prison { };
> +  
> +  proj = proj_6_1_0;
>  
> -  proj = callPackage ../development/libraries/proj { };
> +  proj_6_1_0 = callPackage ../development/libraries/proj { };
> +
> +  proj_5_2_0 = callPackage ../development/libraries/proj/5.2.0.nix { };

Because I misread [this](https://nixos.org/nixpkgs/manual/#sec-organisation).  Happy to take it out if you like.
