From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Tue, 25 Feb 2020 06:17:26 +0000
Message-ID: <77884.rc383677664@nixpkgs.nixlore.dev>
In-Reply-To: <77884@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r383677664
X-GitHub-Login: doronbehar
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

Could you please write a reason for disabling the tests?
