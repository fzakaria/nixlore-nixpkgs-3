From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: cleaner environment handling
Date: Wed, 21 Jan 2015 09:53:34 +0000
Message-ID: <4320.c70810804@nixpkgs.nixlore.dev>
In-Reply-To: <4320@nixpkgs.nixlore.dev>
References: <4320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4320#issuecomment-70810804
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c just `git grep LOCALE_ARCHIVE` or `git grep glibcLocales` should do the trick. I think everything that's on master now is properly shielded to eval only on Linux. I wonder if I should change those remaining usages, they're mostly in build helpers etc so will cause massive rebuild and I can't test some of them (e.g. Haskell).

Maybe these could be updated together with the normal updates of such
expressions then.

I don't like mass rebuilds, either.
