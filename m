From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nvme to default availableKernelModules
Date: Fri, 20 Mar 2020 10:38:24 +0000
Message-ID: <82988.rc395553898@nixpkgs.nixlore.dev>
In-Reply-To: <82988.patch.cbf2e380147d@nixpkgs.nixlore.dev>
References: <82988@nixpkgs.nixlore.dev> <82988.patch.cbf2e380147d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82988#discussion_r395553898
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -215,6 +215,9 @@ in
>  
>              # SD cards and internal eMMC drives.
>              "mmc_block"
> +            
> +            # NVMe devices.
> +            "nvme"

nixos-generate-config also takes care of this usually.
