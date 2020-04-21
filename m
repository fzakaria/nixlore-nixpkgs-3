From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Tue, 21 Apr 2020 00:28:02 +0000
Message-ID: <83253.rc411781967@nixpkgs.nixlore.dev>
In-Reply-To: <83253.rc411050098@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev> <83253.rc411050098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#discussion_r411781967
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/prow/default.nix b/pkgs/applications/networking/cluster/prow/default.nix
> @@ -2,41 +2,39 @@
>  
>  buildGoModule rec {
>    pname = "prow-unstable";
> -  version = "2019-08-14";
> -  rev = "35a7744f5737bbc1c4e1256a9c9c5ad135c650e4";
> +  version = "2020-03-26";
> +  rev = "b51b6f39db5d29213a72bfbac238f41c9b24462a";

Should be sorted now.
