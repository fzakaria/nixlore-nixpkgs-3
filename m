From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kail: init at 0.6.0
Date: Wed, 11 Jul 2018 06:59:56 +0000
Message-ID: <43278.rc201582338@nixpkgs.nixlore.dev>
In-Reply-To: <43278.rc201496143@nixpkgs.nixlore.dev>
References: <43278@nixpkgs.nixlore.dev> <43278.rc201496143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43278#discussion_r201582338
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kail/default.nix b/pkgs/tools/networking/kail/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  # cd $GOPATH/src/github.com/boz/kail
> +  # dep init
> +  # dep2nix
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "kubernetes log viewer";
> +    homepage = "https://github.com/boz/kail";

I don't like too this! I just read your comment and I could also add it's hard for new comers to know this syntax. But I always tries to refer to the manual which doesn't use quote for urls:/
