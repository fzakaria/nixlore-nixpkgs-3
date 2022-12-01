From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] VM test closure checks
Date: Thu, 01 Dec 2022 16:27:07 +0000
Message-ID: <70981.rc1037325345@nixpkgs.nixlore.dev>
In-Reply-To: <70981.patch.84f7e76e8eed@nixpkgs.nixlore.dev>
References: <70981@nixpkgs.nixlore.dev> <70981.patch.84f7e76e8eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70981#discussion_r1037325345
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -410,6 +410,27 @@ in
>            '';
>        };
>  
> +    # FIXME: should move this to top-level.nix.
> +    system.forbiddenDependencies = mkOption {

i'll split this in to a separate pr and address the FIXME
