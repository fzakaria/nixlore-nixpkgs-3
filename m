From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:35:51 +0000
Message-ID: <606534.rc5035528851@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035528851
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223163551.7evxliV1feFBLiezOQHjmJ8qhFsp8w8oMoJ3glC4Rh4@z>

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -237,35 +250,42 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
> -      "msx_bridge"
>        "musiccast"
>        "opensubsonic"
> +      "overcast"
>        "plex"
>        "plex_connect"
>        "profiler"
> -      "sendspin"

built-in now
