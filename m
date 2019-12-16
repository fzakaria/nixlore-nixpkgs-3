From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Mon, 16 Dec 2019 07:33:33 +0000
Message-ID: <72828.c565939951@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-565939951
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on PRs, we definitely don't. Ofborg is able to perform a test by doing `@GrahamOfBorg test <test>`, but it's up to someone with ofborg permissions to call it, and know that the package change relates to that tests.

When a package's derivation on a PR changes, then it would only transitively change the tests' derivations that it really affects, right? Couldn't ofborg automatically determine this and then rerun these tests? Or has this already been tried and there were problems that my naive assumption does not reflect?
