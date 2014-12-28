From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build GHC without GMP integer library
Date: Sun, 28 Dec 2014 21:23:54 +0000
Message-ID: <5493.c68219970@nixpkgs.nixlore.dev>
In-Reply-To: <5493@nixpkgs.nixlore.dev>
References: <5493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5493#issuecomment-68219970
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the Haskell package set structure is going to become much simpler in the future: https://github.com/peti/nixpkgs/blob/haskell-ng/pkgs/top-level/all-packages.nix#L3350.

I guess, it would be nice to have a generic `buildmk` argument to GHC that people can use to pass arbitrary settings to the build. I'll try to figure something out.
