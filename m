From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: fix cargoSha256 (again)
Date: Thu, 19 Dec 2019 22:41:31 +0000
Message-ID: <76060.rc360154382@nixpkgs.nixlore.dev>
In-Reply-To: <76060.rc360140079@nixpkgs.nixlore.dev>
References: <76060@nixpkgs.nixlore.dev> <76060.rc360140079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76060#discussion_r360154382
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/wmfocus.nix b/pkgs/applications/window-managers/i3/wmfocus.nix
> @@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "0jx0h2zyghs3bp4sg8f3vk5rkyprz2dqfqs0v72vmkp3cvgzxbvs";
>    };
>  
> -  cargoSha256 = "1xmc28ns59jcmnv17102s2084baxqdvi0ibbyqwb108385qnixzf";
> +  cargoSha256 = "000000004cb26jc9rynhva0640xgb92wvs7ybqq4bsbb0l1xfxz6";

Good spot! That’s a placeholder I’d put in to test the checksums that never got replaced. I shall drop that commit since it doesn’t build anyway.
