From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Thu, 06 Feb 2020 10:28:49 +0000
Message-ID: <72828.c582837299@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-582837299
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc sure, no reason to nuke it for 20.03, some tests are still in Perl.

However, we should show a warning in 20.03 every time it's used, so people are aware it's deprecated and will be removed for 20.09. Some of the planned refactorings are too big to do in both test drivers, so we should be able to break the perl variant during the next cycle.
