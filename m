From: "jjwatt" <jjwatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hy: 0.17.0 -> 0.18.0
Date: Tue, 07 Apr 2020 21:41:55 +0000
Message-ID: <84661.c610635106@nixpkgs.nixlore.dev>
In-Reply-To: <84661@nixpkgs.nixlore.dev>
References: <84661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84661#issuecomment-610635106
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that the hy project does not include the `tests` in its source distribution from PyPI, so that explains why my `checkPhase` wasn't working properly in `nix-build` :). LMK if it would be preferable to pull the release's code from github (where the tests are) rather than using PyPI.
