From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove outdated overrides for haskellPackages.PyF and haskellPackages.MemoTrie
Date: Mon, 23 Sep 2019 01:40:14 +0000
Message-ID: <69246.c533938669@nixpkgs.nixlore.dev>
In-Reply-To: <69246@nixpkgs.nixlore.dev>
References: <69246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69246#issuecomment-533938669
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guibou Thanks for making this change.

However, the `hackage-packages.nix` should not be modified.  See this video for instructions:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968

Can you rebase this PR to remove the change in `hackage-packages.nix`?

---------------------------------------------------------

I've confirmed that `MemoTrie` and `PyF` can be built, so after you do the above, we can get this PR merged in.
