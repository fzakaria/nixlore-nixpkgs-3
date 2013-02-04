From: "johnnyangle" <johnnyangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-7.0.4-binary build failure: ghc-cabal unsupported operation
Date: Mon, 04 Feb 2013 19:11:08 +0000
Message-ID: <286.c13093510@nixpkgs.nixlore.dev>
In-Reply-To: <286@nixpkgs.nixlore.dev>
References: <286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286#issuecomment-13093510
X-GitHub-Login: johnnyangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, sounds like my kernel is just way too old. 2.6.18 is around seven years
old now. No idea why my admin is using such an old kernel.

For what it is worth, I successfully built ghc-7.4.2, and I'm satisfied
with that for the time being. If somebody wants to mark this a no-fix, I
won't be deeply offended.

On Mon, Feb 4, 2013 at 5:43 AM, Eelco Dolstra notifications@github.comwrote:

> Actually it uses epoll_create1(), which was only introduced in Linux
> 2.6.27. See http://hackage.haskell.org/trac/ghc/ticket/5005.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/286#issuecomment-13079679.
