From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Mon, 29 Jul 2019 08:32:55 +0000
Message-ID: <57608.c515898712@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#issuecomment-515898712
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why this refactoring? What does it bring? The approach with `fooSupport` is common in Nixpkgs.

Have a look at the discussion on this earlier attempt to update this package to meson: https://github.com/NixOS/nixpkgs/pull/51766. The opinion there was that large sets of `enableFoo`-styple options are problematic, and I agree on that part.

> The maintainers of this expression should agree with this refactoring.

This PR has been open for more than 4 months, and none of them commented on it. Maybe I should remove them and add myself?

ping @astsmtl @fuuzetsu @ehmry @fpletz
