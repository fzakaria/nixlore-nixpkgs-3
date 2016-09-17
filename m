From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] More vim plugins
Date: Sat, 17 Sep 2016 17:32:33 +0000
Message-ID: <18688.rc79288395@nixpkgs.nixlore.dev>
In-Reply-To: <18688.patch.c678e121c4de@nixpkgs.nixlore.dev>
References: <18688@nixpkgs.nixlore.dev> <18688.patch.c678e121c4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18688#discussion_r79288395
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -1,7 +1,7 @@
>  # TODO check that no license information gets lost
> -{ fetchurl, bash, stdenv, python, go, cmake, vim, vimUtils, perl, ruby, unzip
> -, which, fetchgit, fetchFromGitHub, fetchhg, fetchzip, llvmPackages, zip
> -, vim_configurable, vimPlugins, xkb_switch, git, rustracerd, fzf

where these not used anymore?
