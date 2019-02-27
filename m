From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Wed, 27 Feb 2019 10:23:46 +0000
Message-ID: <52255.c467807747@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-467807747
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I agree, even if the package set isn't super useful, it's good to be able to have at least the pre-built compiler downloadable from cache.nixos.org, and the ability to build many Haskell executables with DWARF.

I think we should put it into 19.03 but put a warning that it may be changed in the future.

I just pushed https://github.com/nh2/nixpkgs/tree/ghc-dwarf-19.03 but it's still building, so not sure yet if it works.
