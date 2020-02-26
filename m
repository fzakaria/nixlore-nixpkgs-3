From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Wed, 26 Feb 2020 23:04:27 +0000
Message-ID: <77884.rc384821380@nixpkgs.nixlore.dev>
In-Reply-To: <77884.rc383677664@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev> <77884.rc383677664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r384821380
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpv-jsonipc/default.nix b/pkgs/development/python-modules/mpv-jsonipc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "iwalton3";
> +    repo = "python-mpv-jsonipc";
> +    rev = "b9bb0aafc0a454f9b33d655808329c0c2f191259";
> +    sha256 = "04h6k1h1km9nlhdg60p5c1xci4qpr3hdydrp3cxa3qp137iffc5k";
> +  };
> +
> +  # doesn't include tests

I've clarified the comment. The python package itself does not contain tests, I'm not disabling, just following the pattern I was encouraged to follow for other python PRs.
