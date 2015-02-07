From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideScope on haskell-ng packages only passes in Haskell package arguments
Date: Sat, 07 Feb 2015 18:10:21 +0000
Message-ID: <6192.c73375526@nixpkgs.nixlore.dev>
In-Reply-To: <6192@nixpkgs.nixlore.dev>
References: <6192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6192#issuecomment-73375526
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have to explicitly `inherit` anything that's not a Haskell package, and only when using `overrideScope`? Is that by design?
