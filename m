From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Sun, 26 Aug 2018 01:24:35 +0000
Message-ID: <45057.rc212812487@nixpkgs.nixlore.dev>
In-Reply-To: <45057.rc210429759@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.rc210429759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r212812487
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19578,6 +19578,8 @@ with pkgs;
>  
>    EmptyEpsilon = callPackage ../games/empty-epsilon { };
>  
> +  endgame-singularity = callPackage ../games/endgame-singularity { };
> +

Is there a reason not to call this `singularity` as most distros are doing? https://repology.org/metapackage/singularity/versions
The executable should probably also be renamed: https://www.archlinux.org/packages/community/any/singularity/files/
