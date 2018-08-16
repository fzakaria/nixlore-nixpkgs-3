From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Thu, 16 Aug 2018 09:25:42 +0000
Message-ID: <45057.rc210531218@nixpkgs.nixlore.dev>
In-Reply-To: <45057.rc210429759@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.rc210429759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210531218
X-GitHub-Login: fgaz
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

Actually I thought the same applied for the `python2Packages`←→`python.pkgs`+`disabled=!isPy3` thing, but apparently I was wrong?
