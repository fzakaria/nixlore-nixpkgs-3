From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Tue, 30 Aug 2016 10:09:10 +0000
Message-ID: <17699.c243394392@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-243394392
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I've merged the following:
- txaio
- autobahn
- sphinxcontrib-blockdiag
- spingxcontrib-spelling
- ramlifications
- jsonref
- pytest-mock
- pytest-server-fixtures
- pytest-shutil
- pytest-fixture-config

Not all packages were tested on all Python versions, and often tests weren't run.
