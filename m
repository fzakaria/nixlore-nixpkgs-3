From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated proj to 6.1.0
Date: Fri, 14 Jun 2019 19:10:53 +0000
Message-ID: <63134.rc293940989@nixpkgs.nixlore.dev>
In-Reply-To: <63134.patch.5fb072e952a9@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev> <63134.patch.5fb072e952a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134#discussion_r293940989
X-GitHub-Login: vbgl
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

Why is version 5.2.0 kept?
