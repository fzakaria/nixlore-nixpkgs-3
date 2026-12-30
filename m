From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Wed, 30 Dec 2026 20:47:51 +0000
Message-ID: <604293.c8234206276@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#issuecomment-8234206276
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230204751.9AON99mwRe3a4X66_0DE44V6yDW91pC8Gxpybw6ZST4@z>

Great! Thanks for your review, and I apologise for taking your previous remarks a bit personally. I'd like to point out that, since the tests that were failing didn't actually belong to the binary being built here, I decided to scope the tests to `--package pumpkin` as was the case for the build, instead of explicitly skipping them.

Tell me if you want me to do the opposite, but I personally think that matching the scopes between building and testing is the simpler of the two solutions and avoids potentially having to keep skipping more tests in the future!
