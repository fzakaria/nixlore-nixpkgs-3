From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Fri, 12 Oct 2018 03:50:41 +0000
Message-ID: <44441.rc224664485@nixpkgs.nixlore.dev>
In-Reply-To: <44441.rc224580308@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev> <44441.rc224580308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#discussion_r224664485
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shell.nix b/nixos/modules/programs/shell.nix
> @@ -8,12 +8,6 @@ with lib;
> [...]
>    config = {
>  
> -    environment.shellAliases =
> -      { ls = "ls --color=tty";
> -        ll = "ls -l";
> -        l  = "ls -alh";
> -      };
> -

Okay. Moved them to the default of `environment.shellAliases`.
