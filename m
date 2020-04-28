From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/networkd: update configuration options
Date: Tue, 28 Apr 2020 13:52:21 +0000
Message-ID: <82026.rc416630770@nixpkgs.nixlore.dev>
In-Reply-To: <82026.rc389421422@nixpkgs.nixlore.dev>
References: <82026@nixpkgs.nixlore.dev> <82026.rc389421422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82026#discussion_r416630770
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -641,13 +640,13 @@ let
>        '';
>      };
>  
> -    dhcpConfig = mkOption {
> +    dhcpV4Config = mkOption {

For now I just left the "on access" throw in the code as that is the least we could do. I do not really want to make it an alias.
