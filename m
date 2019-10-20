From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.grammatical-parsers: unmark broken
Date: Sun, 20 Oct 2019 22:20:00 +0000
Message-ID: <71383.c544298892@nixpkgs.nixlore.dev>
In-Reply-To: <71383@nixpkgs.nixlore.dev>
References: <71383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71383#issuecomment-544298892
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grammatical-parsers-0.4.1.2 just got pushed to hackage, with a max test size and raised time limit. I'm only here because I'm N levels into a yakshave and I don't think many people are using the package, so let's wait for the package set updates to pull grammatical-parsers-0.4.1.2, then merge this. That way we don't have to do the `dontCheck`/remove `dontCheck` dance.
