From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/tests: Add check-eval.nix to run simple tests.
Date: Fri, 16 Mar 2018 14:02:00 +0000
Message-ID: <36287.c373722243@nixpkgs.nixlore.dev>
In-Reply-To: <36287@nixpkgs.nixlore.dev>
References: <36287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36287#issuecomment-373722243
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This list came from `release.nix` and removing the tests that require a build. `modules.sh` does some fairly intensive stuff outside of the "only eval by default" model of ofborg. Hydra should still do the full testsuite though.

Any thoughts on specific cleanup, given that not all of our tests are eval-only?
