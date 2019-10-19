From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.grammatical-parsers: unmark broken
Date: Sat, 19 Oct 2019 23:39:55 +0000
Message-ID: <71383.c544206237@nixpkgs.nixlore.dev>
In-Reply-To: <71383@nixpkgs.nixlore.dev>
References: <71383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71383#issuecomment-544206237
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed most of your comments. The test failure is a timeout: I suspect on the one particular run, checkers generated a giant test which caused the failure. Are time limits on test suites imposed by nixpkgs or by cabal?
