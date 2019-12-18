From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fpylll: fix arch tests
Date: Wed, 18 Dec 2019 00:43:56 +0000
Message-ID: <75796.c566814854@nixpkgs.nixlore.dev>
In-Reply-To: <75796@nixpkgs.nixlore.dev>
References: <75796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75796#issuecomment-566814854
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what you mean by that.

doing a `pip install fpylll` doesn't require much validation

> I would much prefer to only ignore the tests in question or at least somehow make sure we re-enable the tests on the next update (a comment at a noticeable location would be enough).

The unit tests run and pass, for me, this gives high confidence that the python package is usable in every scenario the authors intended it to be usable in.
