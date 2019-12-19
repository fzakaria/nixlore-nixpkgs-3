From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Thu, 19 Dec 2019 00:51:59 +0000
Message-ID: <72828.c567279102@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-567279102
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc @NinjaTrappeur 
> When a package's derivation on a PR changes, then it would only transitively change the tests' derivations that it really affects, right? Couldn't ofborg automatically determine this and then rerun these tests? Or has this already been tried and there were problems that my naive assumption does not reflect?

I haven't checked the full context of the discussion, but I remember a friend (@symphorien, I think? I'm not 100% sure) tried to work on re-evaluating all tests to check which ones changed, and evaluation was way too long to be reasonably doable, hence my not trying this way and just adding manual `passthru.tests` :)
