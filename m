From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterhorn: init at 50200.6.0
Date: Sun, 19 Jan 2020 19:30:54 +0000
Message-ID: <78029.c576038188@nixpkgs.nixlore.dev>
In-Reply-To: <78029@nixpkgs.nixlore.dev>
References: <78029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78029#issuecomment-576038188
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work, thanks!
`matterhorn` wasn't available in `nix-review`
i had to unmark `matterhorn` and `Unique` as broken (mark as unbroken? `broken = false;` or just remove their `broken = true;`) in `pkgs/development/haskell-modules/hackage-packages.nix` to have it work via `nix-build`
presumably there's some automated system that'd do that at some point
