From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Correct dependencies for haskell-tools-*_0_6_0_0
Date: Sat, 08 Apr 2017 12:43:54 +0000
Message-ID: <24743.c292715698@nixpkgs.nixlore.dev>
In-Reply-To: <24743@nixpkgs.nixlore.dev>
References: <24743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24743#issuecomment-292715698
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's where I had them initially, but this is really a nix failure, the cabal files clearly state that 0.6.0.0 of all the packages are needed. But I guess that applies to many of the overrides in configuration-common and above. Updated incoming.
