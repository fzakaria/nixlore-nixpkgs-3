From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Add 4.11
Date: Mon, 01 May 2017 23:16:06 +0000
Message-ID: <25415.rc114221641@nixpkgs.nixlore.dev>
In-Reply-To: <25415.rc114218590@nixpkgs.nixlore.dev>
References: <25415@nixpkgs.nixlore.dev> <25415.rc114218590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25415#discussion_r114221641
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11714,10 +11714,7 @@ with pkgs;
>      kernelPatches =
>        [ kernelPatches.bridge_stp_helper
>          kernelPatches.p9_fixes
> -        # See pkgs/os-specific/linux/kernel/cpu-cgroup-v2-patches/README.md
> -        # when adding a new linux version

I put it back on the most recent version
