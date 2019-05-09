From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Thu, 09 May 2019 08:46:15 +0000
Message-ID: <60422.rc282391447@nixpkgs.nixlore.dev>
In-Reply-To: <60422.rc279573328@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.rc279573328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r282391447
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -159,6 +159,8 @@ in
>  
>    demoit = callPackage ../servers/demoit { };
>  
> +  deviceTree = callPackage ../os-specific/linux/device-tree.nix {};

I've moved these packages, does the new organization look better?
