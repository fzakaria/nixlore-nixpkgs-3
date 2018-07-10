From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kail: init at 0.6.0
Date: Tue, 10 Jul 2018 23:30:28 +0000
Message-ID: <43278.rc201526781@nixpkgs.nixlore.dev>
In-Reply-To: <43278.rc201496143@nixpkgs.nixlore.dev>
References: <43278@nixpkgs.nixlore.dev> <43278.rc201496143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43278#discussion_r201526781
X-GitHub-Login: infinisil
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

Even though I was the one to open that PR, there was a significant amount of people not liking it: https://github.com/NixOS/nixpkgs/pull/27809#issuecomment-319494507
