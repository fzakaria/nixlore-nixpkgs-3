From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Update extraConfig example text
Date: Thu, 23 Apr 2020 00:43:07 +0000
Message-ID: <79406.rc413428004@nixpkgs.nixlore.dev>
In-Reply-To: <79406.rc413415620@nixpkgs.nixlore.dev>
References: <79406@nixpkgs.nixlore.dev> <79406.rc413415620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79406#discussion_r413428004
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -224,7 +224,11 @@ in
>  
>        extraConfig = mkOption {
>          default = "";
> -        example = "serial; terminal_output.serial";

Sure thing: https://github.com/NixOS/nixpkgs/pull/85832
