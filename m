From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Sat, 04 Aug 2018 07:06:48 +0000
Message-ID: <44441.rc207701901@nixpkgs.nixlore.dev>
In-Reply-To: <44441.rc207701722@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev> <44441.rc207701722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#discussion_r207701901
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -107,7 +107,11 @@ in
>      };
>  
>      environment.shellAliases = mkOption {
> -      default = {};

I just moved these aliases that were in `nixos/modules/programs/shell.nix` to here without any specific reason. Empty default is fine or better I think though.
