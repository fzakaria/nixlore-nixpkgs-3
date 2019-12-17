From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Tue, 17 Dec 2019 11:48:10 +0000
Message-ID: <72828.c566508218@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-566508218
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and @tfc spoke about refactoring larger parts, and making the test driver more something like a library (which could also use other virtualization/isolation platforms except qemu).
Currently, we have some back and forth between who's rendering what, and how the `testScript` is being passed etc, which is a bit spaghetti-esque.

I don't really want to touch that as long as the perl test driver is still around, but happy to tackle that afterwards.
