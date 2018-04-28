From: "emanuelbuholzer" <emanuelbuholzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build statically linked Haskell binaries?
Date: Sat, 28 Apr 2018 19:09:31 +0000
Message-ID: <6855.c385199089@nixpkgs.nixlore.dev>
In-Reply-To: <6855@nixpkgs.nixlore.dev>
References: <6855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6855#issuecomment-385199089
X-GitHub-Login: emanuelbuholzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AleXoundOS as with the release of Stack 1.7.1 statically linked Linux bindists are no longer available, due to difficulty with GHC 8.2.2 on Alpine Linux. Source and more information on the [Haskell Cafe Mailing List](http://mail.haskell.org/pipermail/haskell-cafe/2018-April/128997.html).

It looks like this is a problem also affecting Stack 1.6, [relevant Issue here](https://github.com/commercialhaskell/stack/issues/3518). @kindaro has done an excellent brief report about the current situation. You may avoid this problem on Windows or OSX, but I‘m unsure if this is really true.

I‘m not sure if the now unavailable feature would solve your problem. If it does, a downgrade may help.
