From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu module: add virtualisation.cores option
Date: Tue, 18 Apr 2017 20:49:33 +0000
Message-ID: <24999.rc112060384@nixpkgs.nixlore.dev>
In-Reply-To: <24999.patch.4585fdb9d462@nixpkgs.nixlore.dev>
References: <24999@nixpkgs.nixlore.dev> <24999.patch.4585fdb9d462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24999#discussion_r112060384
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -244,6 +245,17 @@ in
>            '';
>        };
>  
> +    virtualisation.cores =
> +      mkOption {
> +        default = 1;

Maybe add a type?
