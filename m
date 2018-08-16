From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Thu, 16 Aug 2018 20:50:55 +0000
Message-ID: <45057.rc210737478@nixpkgs.nixlore.dev>
In-Reply-To: <45057.rc210429759@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.rc210429759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210737478
X-GitHub-Login: timokau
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

Same here, I actually meant to ping you @dotlambda. Somehow the matching first two letters got me confused :grin:
