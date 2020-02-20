From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gh: fix authentication
Date: Thu, 20 Feb 2020 07:03:08 +0000
Message-ID: <80604.rc381815113@nixpkgs.nixlore.dev>
In-Reply-To: <80604.rc381812488@nixpkgs.nixlore.dev>
References: <80604@nixpkgs.nixlore.dev> <80604.rc381812488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80604#discussion_r381815113
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gh/default.nix b/pkgs/applications/version-management/git-and-tools/gh/default.nix
> @@ -27,6 +27,16 @@ buildGoModule rec {
>      done
>    '';
>  
> +  # should be in the next release
> +  # https://github.com/cli/cli/issues/401#issuecomment-586918622
> +  # https://github.com/cli/cli/issues/401#issuecomment-588261787

It isn't an error, linking to two separate comments in the thread by the upstream maintainer.
