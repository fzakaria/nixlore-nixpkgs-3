From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Sun, 20 Oct 2019 01:25:42 +0000
Message-ID: <71378.rc336759573@nixpkgs.nixlore.dev>
In-Reply-To: <71378.rc336724924@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev> <71378.rc336724924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#discussion_r336759573
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -147,39 +149,43 @@ let
> [...]
>    };
>  
> -  svn-all-fast-export = libsForQt5.callPackage ./svn-all-fast-export { };
> -
>    tig = callPackage ./tig { };
>  
> -  topGit = callPackage ./topgit { };
> +  top-git = callPackage ./topgit { };

oh, i skipped over the aliases at the bottom, LGTM now
