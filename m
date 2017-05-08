From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux-testing-bcachefs: init at 87a9a6e
Date: Mon, 08 May 2017 18:23:01 +0000
Message-ID: <25603.rc115317843@nixpkgs.nixlore.dev>
In-Reply-To: <25603.patch.1efca7b43871@nixpkgs.nixlore.dev>
References: <25603@nixpkgs.nixlore.dev> <25603.patch.1efca7b43871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25603#discussion_r115317843
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, perl, buildLinux, ... } @ args:
> +
> +import ./generic.nix (args // rec {
> +  version = "4.11-git";

Why is it called testing, when 4.11 was already released?
