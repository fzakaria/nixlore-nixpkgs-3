From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default to build with all cores available
Date: Fri, 16 Nov 2018 02:06:27 +0000
Message-ID: <50440.rc234071051@nixpkgs.nixlore.dev>
In-Reply-To: <50440.rc234070245@nixpkgs.nixlore.dev>
References: <50440@nixpkgs.nixlore.dev> <50440.rc234070245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50440#discussion_r234071051
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -117,7 +117,7 @@ in
>  
>        buildCores = mkOption {
>          type = types.int;
> -        default = 1;
> +        default = 0;
>          example = 64;
>          description = ''
>            This option defines the maximum number of concurrent tasks during

Dropped it since, it was redundant with the displayed default value.
