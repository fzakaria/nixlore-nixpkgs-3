From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gh: fix authentication
Date: Thu, 20 Feb 2020 06:53:59 +0000
Message-ID: <80604.rc381812488@nixpkgs.nixlore.dev>
In-Reply-To: <80604.patch.ea6df470e77a@nixpkgs.nixlore.dev>
References: <80604@nixpkgs.nixlore.dev> <80604.patch.ea6df470e77a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80604#discussion_r381812488
X-GitHub-Login: jonringer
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

copy pasta error
```suggestion
```
