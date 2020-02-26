From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Wed, 26 Feb 2020 06:58:12 +0000
Message-ID: <71378.rc384303595@nixpkgs.nixlore.dev>
In-Reply-To: <71378.patch.ddb272bf1d73@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev> <71378.patch.ddb272bf1d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#discussion_r384303595
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -167,43 +169,46 @@ let
> [...]
>  
>  } // lib.optionalAttrs (config.allowAliases or true) (with self; {
>    # aliases
> +  darcsToGit = darcs-to-git;
>    gitAnnex = git-annex;
> +  gitFastExport = git-fast-export;
> +  gitRemoteGcrypt = git-remote-gcrypt;
> +  hubUnstable = hub-unstable;

oops, forgot to suggest this one
```suggestion
```
