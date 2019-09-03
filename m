From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome3.gvfs: fix eval with allowAliases = false
Date: Tue, 03 Sep 2019 01:22:50 +0000
Message-ID: <67935.rc320064009@nixpkgs.nixlore.dev>
In-Reply-To: <67935.rc320063204@nixpkgs.nixlore.dev>
References: <67935@nixpkgs.nixlore.dev> <67935.rc320063204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67935#discussion_r320064009
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
> @@ -1,20 +1,52 @@
> [...]
> +, openssh
> +, libsecret
> +, libgdata
> +, python3
>  }:
>  
>  let
>    pname = "gvfs";

I was trying to avoid rebuilds but with gvfs, it probably will not be so bad.
