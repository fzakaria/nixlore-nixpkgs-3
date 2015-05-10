From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-helper fails to test
Date: Sun, 10 May 2015 18:22:52 +0000
Message-ID: <7793.c100677682@nixpkgs.nixlore.dev>
In-Reply-To: <7793@nixpkgs.nixlore.dev>
References: <7793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7793#issuecomment-100677682
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test suite failures (like this one) are best reported upstream. We can work around the issue in Nixpkgs, i.e. by disabling the test suite, but that approach is sub-optimal, really. What we want is for the test suite to succeed!

I'll close this ticket in favor of https://github.com/DanielG/cabal-helper/issues/2.
