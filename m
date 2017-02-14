From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixups after new security wrapper
Date: Tue, 14 Feb 2017 22:30:29 +0000
Message-ID: <22806.rc101160320@nixpkgs.nixlore.dev>
In-Reply-To: <22806.patch.448acd8e5e72@nixpkgs.nixlore.dev>
References: <22806@nixpkgs.nixlore.dev> <22806.patch.448acd8e5e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22806#discussion_r101160320
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -1,7 +1,7 @@
>  { config, lib, pkgs, ... }:
>  let
>  
> -  inherit (config.security) wrapperDir wrappers setuidPrograms;
> +  inherit (config.security) wrapperDir wrappers;

:+1:
