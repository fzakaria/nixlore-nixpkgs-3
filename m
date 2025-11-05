From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Machine-dependent testing in NixOS
Date: Wed, 05 Nov 2025 22:28:16 +0000
Message-ID: <18344.c3493852135@nixpkgs.nixlore.dev>
In-Reply-To: <18344@nixpkgs.nixlore.dev>
References: <18344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18344#issuecomment-3493852135
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assumed this was stale, if not lets reopen it

Ah, well... I was just curious, because the way we're currently doing it in Vuizvui is a lot of maintenance[^1] to do downstream and if there already would be a solution in nixpkgs that would work well, I'd be more than happy to switch to it.

[^1]: Currently done *very* rudimentary, we essentially just remove the tests that were renamed or removed upstream, but haven't updated the tests in a long time.
