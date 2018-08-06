From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.04.14 -> 4.15.2018.08.03
Date: Mon, 06 Aug 2018 09:10:27 +0000
Message-ID: <44533.rc207821767@nixpkgs.nixlore.dev>
In-Reply-To: <44533.rc207819236@nixpkgs.nixlore.dev>
References: <44533@nixpkgs.nixlore.dev> <44533.rc207819236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44533#discussion_r207821767
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -1,22 +1,21 @@
>  { stdenv, buildPackages, hostPlatform, fetchgit, perl, buildLinux, ... } @ args:
>  
>  buildLinux (args // rec {
> -  version = "4.15.2018.04.14";
> +  version = "4.15.2018.08.03";
>    modDirVersion = "4.15.0";

yes indeed https://evilpiepirate.org/git/bcachefs.git/commit/?id=0adb32858b0bddf4ada5f364a84ed60b196dbcda
