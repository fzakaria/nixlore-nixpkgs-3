From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable library-for-ghci by default
Date: Thu, 11 Apr 2019 18:46:37 +0000
Message-ID: <59297.c482249427@nixpkgs.nixlore.dev>
In-Reply-To: <59297@nixpkgs.nixlore.dev>
References: <59297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59297#issuecomment-482249427
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch applied, every single `ghc` compiler build on `hydra.nixos.org` has failed.

Let's hope that this was caused by some freak accident / issue on Hydra itself. I'll try restarting the builds ASAP, but this does look a little strange.
