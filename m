From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-emphasize-code: mark unbroken
Date: Sun, 27 Oct 2019 22:56:00 +0000
Message-ID: <72119.c546743654@nixpkgs.nixlore.dev>
In-Reply-To: <72119@nixpkgs.nixlore.dev>
References: <72119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72119#issuecomment-546743654
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee Yes, I believe it is.  If you open a PR for the backport to the `release-19.09` branch, I will review it.

@peti Just to make sure, when backporting these kinds of changes to 19.09, it is okay to directly modify `pkgs/development/haskell-modules/hackage-packages.nix`, right?

_edit_: I moved this question to the actual PR: https://github.com/NixOS/nixpkgs/pull/72200#issuecomment-547173188
