From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2018 -> 2018-final
Date: Mon, 04 Mar 2019 11:31:16 +0000
Message-ID: <56797.rc262021921@nixpkgs.nixlore.dev>
In-Reply-To: <56797.patch.2eeb7a9e69aa@nixpkgs.nixlore.dev>
References: <56797@nixpkgs.nixlore.dev> <56797.patch.2eeb7a9e69aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56797#discussion_r262021921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -108,23 +108,7 @@ let
> [...]
> -        # The canonical source moves quickly and will be broken almost immediately
> -        http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/archive
> -
> -        # Should be stable for historic, archived releases
> -        # http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2018/tlnet-final/archive
> -        # TODO: use this later when 2018 is archived
> -
> +        http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2018/tlnet-final/archive

If multiple mirros are desirable you could add `ftp://tug.org/texlive/historic/2018/tlnet-final/archive/`.
