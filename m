From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Sun, 30 Dec 2018 00:24:51 +0000
Message-ID: <52989.rc244521382@nixpkgs.nixlore.dev>
In-Reply-To: <52989.rc244496711@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev> <52989.rc244496711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#discussion_r244521382
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23275,4 +23275,6 @@ in
>    newlibCross = callPackage ../development/misc/newlib {
>      stdenv = crossLibcStdenv;
>    };
> +
> +  frogatto = callPackage ../games/frogatto { };

Oh, right! Actually, there is a `### GAMES` section that seems even more appropriate.
