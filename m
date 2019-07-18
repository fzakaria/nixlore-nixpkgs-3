From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 18:20:09 +0000
Message-ID: <65017.rc305052806@nixpkgs.nixlore.dev>
In-Reply-To: <65017.rc304989190@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev> <65017.rc304989190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#discussion_r305052806
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -5,7 +5,7 @@
>  , libelf, libvdpau, python3Packages
>  , libglvnd
>  , enableRadv ? true
> -, galliumDrivers ? ["auto"]
> +, galliumDrivers ? ["auto" "iris" ]

https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512896254
