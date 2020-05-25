From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [haskell-updates] Add maralorn as maintainer for same haskell packages
Date: Mon, 25 May 2020 16:18:48 +0000
Message-ID: <88834.c633640580@nixpkgs.nixlore.dev>
In-Reply-To: <88834@nixpkgs.nixlore.dev>
References: <88834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88834#issuecomment-633640580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's a problem with this, as hackage2nix appears to complain about broken packages having a maintainer (namely because of `cabal-fmt`).

EDIT: Now fixed by af34dbe6c4e1cdf29bc63d85549651868d4f06a4.
