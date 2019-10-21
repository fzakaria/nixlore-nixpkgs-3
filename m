From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: add `pipe` function
Date: Mon, 21 Oct 2019 11:17:12 +0000
Message-ID: <71348.c544468666@nixpkgs.nixlore.dev>
In-Reply-To: <71348@nixpkgs.nixlore.dev>
References: <71348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71348#issuecomment-544468666
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where I concede that the ending run of parens is a bit of a nuisance.

Not just that, you cannot just reorder elements without re-shuffling the parens, or insert new ones without keeping track of the closing parens. Plus, as you say, that all will go away anyway once nix gains a good pretty-printer.
