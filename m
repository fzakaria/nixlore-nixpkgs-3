From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 04:05:42 +0000
Message-ID: <50293.rc232891556@nixpkgs.nixlore.dev>
In-Reply-To: <50293.patch.06c403e846dc@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev> <50293.patch.06c403e846dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#discussion_r232891556
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1092,7 +1092,6 @@ with pkgs;
>    };
>  
>    cataract          = callPackage ../applications/misc/cataract { };
> -  cataract-unstable = callPackage ../applications/misc/cataract/unstable.nix { };

No, cataract-unstable is newer.
