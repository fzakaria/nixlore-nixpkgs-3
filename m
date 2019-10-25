From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.LeaderF: init at 2019-10-15
Date: Fri, 25 Oct 2019 08:55:47 +0000
Message-ID: <71972.c546266853@nixpkgs.nixlore.dev>
In-Reply-To: <71972@nixpkgs.nixlore.dev>
References: <71972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71972#issuecomment-546266853
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to do as much due diligence as possible. However, I would appreciate it if anyone can answer these questions for me:

1. Do I need to add myself as a maintainer using `overrides.nix`?
2. I inserted a kind of ugly but necessary hack inside of `overrides.nix` to get Neovim to build correctly. Could someone take a look and let me know if that's acceptable? The hack is only necessary because the `$HOME` environment variable gets set to `/homeless-shelter`, which the build process doesn't necessarily have permissions to write to.
3. I'm not sure how to run `nix path-info -S` or `nix-shell -p nix-review --run "nix-review wip"` relative to my new package, which I created inside of a local git repo.
