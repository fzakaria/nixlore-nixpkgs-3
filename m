From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Add 4.11
Date: Mon, 01 May 2017 22:52:16 +0000
Message-ID: <25415.rc114218590@nixpkgs.nixlore.dev>
In-Reply-To: <25415.patch.9f6742fb106f@nixpkgs.nixlore.dev>
References: <25415@nixpkgs.nixlore.dev> <25415.patch.9f6742fb106f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25415#discussion_r114218590
X-GitHub-Login: 7c6f434c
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

I think the lines about updating should be kept (looking how we blindly copypasted 4.10 it's better to have some reminder…), but the short-term FIXME below should be deleted
