From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix broken, possibly due to multiple outputs
Date: Wed, 27 Sep 2017 13:54:31 +0000
Message-ID: <29222.c332528511@nixpkgs.nixlore.dev>
In-Reply-To: <29222@nixpkgs.nixlore.dev>
References: <29222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29222#issuecomment-332528511
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed by http://hackage.haskell.org/package/cabal2nix-2.6, which is now in `master`.
