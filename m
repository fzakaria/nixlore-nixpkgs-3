From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: enable working, fix fixable, disable broken tests
Date: Fri, 10 Aug 2018 20:04:53 +0000
Message-ID: <44825.c412191135@nixpkgs.nixlore.dev>
In-Reply-To: <44825@nixpkgs.nixlore.dev>
References: <44825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44825#issuecomment-412191135
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra >.< IMHO This PR's title clearly describes what this does and combined with "package name: (fix|disable) tests"-like commit messages I'm hard pressed to come up with something better.

> actual motivation

Sorry, but I can not be not snarky about this, either don't take this personally, or ignore the rest of the comment.

Eh? "I want to run tests provided by package authors, I want packages explicitly specify when some of their tests are broken, I don't want broken tests to prevent me from building the rest of my system until said tests are fixed." Duh? IMHO clicking the #33599 link would've saved you from writing that comment.

I copied issue titles into the OP (for people that can't click more than one layer deep, I guess) and edited #39464's OP to be a bit clearer (that one could've been better, true, but that striked out OP was written that way because #39464 is the central PR, but #39463 was PRed before it, and so it made sense to do it that way at the time).
