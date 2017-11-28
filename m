From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing 4.14-rc2 -> 4.15-rc1
Date: Tue, 28 Nov 2017 12:36:18 +0000
Message-ID: <32137.rc153478907@nixpkgs.nixlore.dev>
In-Reply-To: <32137.rc153477275@nixpkgs.nixlore.dev>
References: <32137@nixpkgs.nixlore.dev> <32137.rc153477275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32137#discussion_r153478907
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12577,7 +12577,6 @@ with pkgs;
>    linux_testing = callPackage ../os-specific/linux/kernel/linux-testing.nix {
>      kernelPatches = [
>        kernelPatches.bridge_stp_helper
> -      kernelPatches.p9_fixes

As I understand, they are with this commit. https://github.com/torvalds/linux/commit/d18bee424b129aa4755268feeeb1ee16cbde6afa
