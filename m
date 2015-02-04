From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library system-fileio tests fail
Date: Wed, 04 Feb 2015 17:50:56 +0000
Message-ID: <6144.c72903019@nixpkgs.nixlore.dev>
In-Reply-To: <6144@nixpkgs.nixlore.dev>
References: <6144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6144#issuecomment-72903019
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What makes you think that this might be a Nix packaging issue?

Note that `cabal2nix` doesn't package anything. We build the distribution tarballs from Hackage.
