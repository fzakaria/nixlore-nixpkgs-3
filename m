From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: init at unstable-2019-05-07
Date: Sun, 19 May 2019 12:44:29 +0000
Message-ID: <26537.rc285378729@nixpkgs.nixlore.dev>
In-Reply-To: <26537.rc285354161@nixpkgs.nixlore.dev>
References: <26537@nixpkgs.nixlore.dev> <26537.rc285354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26537#discussion_r285378729
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lifelines/default.nix b/pkgs/applications/misc/lifelines/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    ncurses
> +    perl
> +  ];
> +  nativeBuildInputs = [ autoreconfHook bison ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Genealogy tool with ncurses interface";
> +    homepage = "http://marcno.github.io/lifelines";

@c0bw3b thanks! I had just assumed the values were still valid... I guess that was a bad assumption.
