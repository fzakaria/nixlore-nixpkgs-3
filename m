From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: amdgpu-pro update
Date: Thu, 05 Oct 2017 07:59:22 +0000
Message-ID: <29698.rc142871584@nixpkgs.nixlore.dev>
In-Reply-To: <29698.rc142426823@nixpkgs.nixlore.dev>
References: <29698@nixpkgs.nixlore.dev> <29698.rc142426823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29698#discussion_r142871584
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/amdgpu-pro.nix b/nixos/modules/hardware/video/amdgpu-pro.nix
> @@ -31,17 +35,25 @@ in
>  
>      boot.extraModulePackages = [ package ];
>  
> +    boot.kernelPackages =

4.13 is the only maintained branch newer than 4.9 ATM (4.9 is the latest longterm branch).
