From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Sat, 04 Aug 2018 11:21:26 +0000
Message-ID: <44441.rc207706431@nixpkgs.nixlore.dev>
In-Reply-To: <44441.rc207701722@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev> <44441.rc207701722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#discussion_r207706431
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -107,7 +107,11 @@ in
>      };
>  
>      environment.shellAliases = mkOption {
> -      default = {};

> Made default environment.shellAliases empty.

Note it was just a remark. I have no opinion really on the matter.
