From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Sun, 26 Aug 2018 10:31:45 +0000
Message-ID: <45057.rc212821408@nixpkgs.nixlore.dev>
In-Reply-To: <45057.rc210429759@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.rc210429759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r212821408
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

Singularity is taken:
```
Attribute name: nixpkgs.singularity
Package name: singularity
Version: 2.5.1
Description: Designed around the notion of extreme mobility of compute and reproducible science, Singularity enables users to have full control of their operating system environment
```

For the same reason I also changed the exe name (not that bad since an exe name equal to the pkg name is not surprising). Should I revert it to `singularity`?
