From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Latest version of mvc
Date: Sun, 04 Jan 2015 10:55:27 +0000
Message-ID: <5520.c68628791@nixpkgs.nixlore.dev>
In-Reply-To: <5520@nixpkgs.nixlore.dev>
References: <5520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5520#issuecomment-68628791
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you've bumped the version manually, I believe the preferred method is to re-generate the expression using cabal2nix.
Also, mentioning haskell somewhere in the subject might make it easier for interested maintainers to notice your PR.
