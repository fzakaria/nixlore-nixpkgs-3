From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 03:56:31 +0000
Message-ID: <50293.rc232890548@nixpkgs.nixlore.dev>
In-Reply-To: <50293.patch.06c403e846dc@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev> <50293.patch.06c403e846dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#discussion_r232890548
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15983,8 +15983,6 @@ with pkgs;
>  
>    bspwm = callPackage ../applications/window-managers/bspwm { };
>  
> -  bspwm-unstable = callPackage ../applications/window-managers/bspwm/unstable.nix { };

OK, bspwm is newer.
