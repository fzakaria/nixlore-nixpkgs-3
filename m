From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvsq: init at 1.10
Date: Mon, 10 Feb 2020 17:25:05 +0000
Message-ID: <79737.rc377205790@nixpkgs.nixlore.dev>
In-Reply-To: <79737.patch.df7ee19182c5@nixpkgs.nixlore.dev>
References: <79737@nixpkgs.nixlore.dev> <79737.patch.df7ee19182c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79737#discussion_r377205790
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/cvsq/default.nix b/pkgs/applications/version-management/cvsq/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, fetchurl, makeWrapper,
> +  cvs, perl, nettools, findutils,
> +  rsync, coreutils, diffutils } :

Personally I prefer every argument in it's own line, no big deal though but I think it makes sense and the diffs nicer.
