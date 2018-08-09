From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: patch wrong st-0.7 terminfo
Date: Thu, 09 Aug 2018 11:44:21 +0000
Message-ID: <44811.c411729670@nixpkgs.nixlore.dev>
In-Reply-To: <44811@nixpkgs.nixlore.dev>
References: <44811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44811#issuecomment-411729670
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing/upgrading terminfo DB sounds good to me!

* Might make sense to package/ship terminfo separately? Related: https://github.com/NixOS/nixpkgs/pull/41544 .
Ideally once we move to it, future terminfo updates wouod not trigger mass rebuilds... 

Not to hijack this PR but if we're eating an ncurses build anyway... :)

* "While we're at it" :P, why not bump to latest ncurses release? How do we feel about that?

https://invisible-island.net/ncurses/NEWS.html#t20180804

----

IIRC while there are other goodies there is precedent for picking this st fix in particular. I was looking through all this recently re:termite and some issues I was having with screen (and TERM=termite vs TERM=xterm-termite, lol)

----

Anyway LGTM but haven't given any hands-on checking of the result.
