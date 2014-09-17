From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Gnupg
Date: Wed, 17 Sep 2014 13:42:47 +0000
Message-ID: <4120.c55894758@nixpkgs.nixlore.dev>
In-Reply-To: <4120@nixpkgs.nixlore.dev>
References: <4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4120#issuecomment-55894758
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'll add a comment making it more explicit that some of the parameters are optional.  In some sense it is implicitly noted because those with ? null can be omitted and the expression will still try to build, while the ones without a default option will cause nix to give an error and not even try to build, but I agree that explicitly commenting about them is better.

The gnupg2_1 top-level expressions is what builds gnupg/git.nix.  Do you think I should delete both gnupg/git.nix and remove gnupg2_1 from top-level?

I'll also add myself to the maintainers.
