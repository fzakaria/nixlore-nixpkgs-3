From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Thu, 09 May 2019 11:18:28 +0000
Message-ID: <60422.rc282442652@nixpkgs.nixlore.dev>
In-Reply-To: <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r282442652
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -159,6 +159,10 @@ in
>  
>    demoit = callPackage ../servers/demoit { };
>  
> +  deviceTree = callPackage ../os-specific/linux/device-tree {};

No camelCase in package attributes please.
