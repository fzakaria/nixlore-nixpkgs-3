From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tewisay: init at git-2017-04-14
Date: Fri, 05 Jan 2018 14:15:58 +0000
Message-ID: <33457.rc159884591@nixpkgs.nixlore.dev>
In-Reply-To: <33457.patch.5cdc60e0c0b5@nixpkgs.nixlore.dev>
References: <33457@nixpkgs.nixlore.dev> <33457.patch.5cdc60e0c0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33457#discussion_r159884591
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2412,6 +2412,8 @@ with pkgs;
>  
>    go-mtpfs = callPackage ../tools/filesystems/go-mtpfs { };
>  
> +  go-runewidth = callPackage ../development/tools/go-runewidth { };

Useless since this is a Go dep
