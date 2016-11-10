From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] subsurface init at 4.5.6 and dependencies (libdivecomputer, libmarble-ssrf, libgit2 @ 0.23.2)
Date: Thu, 10 Nov 2016 21:23:07 +0000
Message-ID: <20311.rc87488259@nixpkgs.nixlore.dev>
In-Reply-To: <20311.patch.90377526eba1@nixpkgs.nixlore.dev>
References: <20311@nixpkgs.nixlore.dev> <20311.patch.90377526eba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20311#discussion_r87488259
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7029,6 +7039,7 @@ in
>    );
>  
>    libgit2_0_21 = callPackage ../development/libraries/git2/0.21.nix { };

Did you try to remove this (and upgrade all packages). Assuming semantic versioning the new version should be compatible.
