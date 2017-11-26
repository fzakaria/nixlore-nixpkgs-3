From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Aarch64 Netboot
Date: Sun, 26 Nov 2017 00:35:06 +0000
Message-ID: <32031.rc153057150@nixpkgs.nixlore.dev>
In-Reply-To: <32031.rc153050381@nixpkgs.nixlore.dev>
References: <32031@nixpkgs.nixlore.dev> <32031.rc153050381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32031#discussion_r153057150
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -126,6 +126,30 @@ in rec {
>        '';
>      };
>  
> +  netboot.aarch64-linux = let build = (import lib/eval-config.nix {

Fixed
