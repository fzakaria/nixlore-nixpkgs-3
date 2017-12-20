From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pup: rename attr, go-pup -> pup, clean up, 20160425-e76307d -> 0.4.0, add meta
Date: Wed, 20 Dec 2017 00:56:15 +0000
Message-ID: <32872.rc157915012@nixpkgs.nixlore.dev>
In-Reply-To: <32872.patch.ec10cd528e46@nixpkgs.nixlore.dev>
References: <32872@nixpkgs.nixlore.dev> <32872.patch.ec10cd528e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32872#discussion_r157915012
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4136,6 +4134,8 @@ with pkgs;
>      libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
>    };
>  
> +  pup = callPackage ../development/tools/pup { };

Please move it to the development/tools (`### DEVELOPMENT / TOOLS`) section.
