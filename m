From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Fri, 06 Apr 2018 00:28:00 +0000
Message-ID: <38485.rc179635047@nixpkgs.nixlore.dev>
In-Reply-To: <38485.patch.c6f7d4367894@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev> <38485.patch.c6f7d4367894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#discussion_r179635047
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -130,26 +131,36 @@ in
> [...]
> +        deployment, or when building virtual machines. See its
> +        description in the Nixpkgs manual for more details.
> 
>          Ignored when `nixpkgs.pkgs` is set.
>        '';
>      };
> 
> -    system = mkOption {

Renaming this breaks nixops.
