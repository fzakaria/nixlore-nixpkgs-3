From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 23:54:03 +0000
Message-ID: <513364.rc3408775485@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408665661@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408665661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408775485
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613235403._ma_KRDoitDz6bB8rvLI-8twtGfe9H9OWIErxqyPFm8@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-8QZg+K/ROa0Z+5xFWvsqGPjM0pu9k24t/MS2zw02iy0=";
> +  };
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    wrapGAppsHook3

That's an error, removed now.
