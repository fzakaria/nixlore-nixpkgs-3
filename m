From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] Doxygen Docs for Nixpkgs Internals
Date: Sat, 10 Feb 2018 00:02:49 +0000
Message-ID: <34558.c364604161@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558#issuecomment-364604161
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the general idea, but I find the markup to be uber ugly.

We already have the documentation that many people (including me) hate to edit because of docbook XML, now it seems to me that you want make me hate to edit the lib because of this Javadoc-style @trash.

No offense, my problem is not with this PR specifically, but with @trash in general.

I would love to have exactly this idea implemented with `haddock` instead of `doxygen`. `haddock` docstrings are beautiful.
Also, `haddock` parses Haskell, nix is more like Haskell than like C++.
