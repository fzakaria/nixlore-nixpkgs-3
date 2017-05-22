From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] znapzend service: Added options for logging and nodestroy
Date: Mon, 22 May 2017 01:16:59 +0000
Message-ID: <25960.rc117649269@nixpkgs.nixlore.dev>
In-Reply-To: <25960.patch.d6fc8b729b5e@nixpkgs.nixlore.dev>
References: <25960@nixpkgs.nixlore.dev> <25960.patch.d6fc8b729b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25960#discussion_r117649269
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
> @@ -26,7 +26,7 @@ in
>  
>        noDestroy = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = false;

Default for `noDestroy` should be false, not true
