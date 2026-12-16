From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Wed, 16 Dec 2026 12:27:06 +0000
Message-ID: <602710.c7770612345@nixpkgs.nixlore.dev>
In-Reply-To: <602710@nixpkgs.nixlore.dev>
References: <602710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602710#issuecomment-7770612345
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> == quiver-launcher-unwrapped ==
> this derivation will be built:
>   /nix/store/6vwnicp3sdl4pqr6ingq3kvjjm0splv4-source.drv
> error: some outputs of '/nix/store/6vwnicp3sdl4pqr6ingq3kvjjm0splv4-source.drv' are not valid, so checking is not possible
>        Hint: --rebuild and --check error if the derivation was not previously built and cannot be substituted.
>              Remove it to perform a fresh build, or use --repair to rewrite missing or corrupted builds in the store.
> STATUS: failed (exit 1)
> ```

I explained this package failure in the description. It is marked as unfree which means it isn't built by hidra and not in the cache. it was before which might be confusing but the hydra page shows a banner indicating that it isn't build anymore due too an eval error (which is caused by being unfree)
