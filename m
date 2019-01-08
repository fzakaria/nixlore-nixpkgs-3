From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsForQt5.qgpgme fails tests (breaking kde/plasma)
Date: Tue, 08 Jan 2019 09:54:31 +0000
Message-ID: <53632.c452239339@nixpkgs.nixlore.dev>
In-Reply-To: <53632@nixpkgs.nixlore.dev>
References: <53632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53632#issuecomment-452239339
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No didn't find that, but yeah, that sure looks exactly like the same issue. I'm guessing the qt issue were never actually fixed:

> [That leaves the qt issue to be done.](https://dev.gnupg.org/T3815#114105)

Blame on the test gives no change at least:
https://github.com/gpg/gpgme/blame/b182838f71d8349d6cd7be9ecfb859b893d09127/lang/qt/tests/t-tofuinfo.cpp#L458
