From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Sat, 15 Dec 2018 17:50:50 +0000
Message-ID: <51971.c447585713@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#issuecomment-447585713
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am happy to admit that i am NOT an expert on the technical details here... The point I’d like to make though, is that I believe this really isn’t an issue on technical details and implications - which this thread went into discussing.

I think that what it boils down to is: Should nixpkgs incorporate modifications to potentially improve/secure or generally augment the way haskell packages are built even if that means it will then differ from upstream/everyone else.

“This works just fine with vanilla cabal but not via nix” doesn’t seem like something desirable?
