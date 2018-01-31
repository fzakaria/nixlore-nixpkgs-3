From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Wed, 31 Jan 2018 15:05:32 +0000
Message-ID: <34351.rc165079562@nixpkgs.nixlore.dev>
In-Reply-To: <34351.rc165018197@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.rc165018197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r165079562
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -151,7 +171,7 @@ let
>          unlink $out/lib/modules/${modDirVersion}/source
>  
>          mkdir -p $dev/lib/modules/${modDirVersion}/build
> -        cp -dpR ../$sourceRoot $dev/lib/modules/${modDirVersion}/source
> +        cp -dpR .. $dev/lib/modules/${modDirVersion}/source

nevermind looks like I haven't pushed the latest changes. Need to rebase with the new kernel updates on master too :'(
