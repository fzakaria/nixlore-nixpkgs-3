From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Tue, 30 Aug 2016 12:49:25 +0000
Message-ID: <17699.c243427497@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-243427497
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed sphinx-jinja as well.

I think it would be really nice to get this in before we branch 16.09. However, there were still quite some issues with this PR and getting these few commits in took me more time than it should. Most significant is that packages weren't building on Python 3.x or that fixing the `checkPhase` was ignored. Furthermore, there were some minor mistakes with the license and maintainer fields.

Please rebase and check whether all packages build on all interpreter versions and whether the tests are actually run as well.
