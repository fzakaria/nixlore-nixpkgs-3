From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apfs-fuse: init at 20190723
Date: Fri, 16 Aug 2019 00:46:47 +0000
Message-ID: <66661.rc314550323@nixpkgs.nixlore.dev>
In-Reply-To: <66661.patch.3b23c5fdf10f@nixpkgs.nixlore.dev>
References: <66661@nixpkgs.nixlore.dev> <66661.patch.3b23c5fdf10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66661#discussion_r314550323
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -560,6 +560,8 @@ in
>  
>    antora = callPackage ../development/tools/documentation/antora {};
>  
> +  apfs-fuse-unstable = callPackage ../tools/filesystems/apfs-fuse/unstable.nix { };

@ealasu seeing as there is only a single version of the software you should keep this as `apfs-fuse`.
