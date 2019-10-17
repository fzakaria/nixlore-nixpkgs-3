From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.28.0 -> 3.30.0, sqlite-analyzer: 3.28.0 -> 3.30.0, resolves #70127 and #68583
Date: Thu, 17 Oct 2019 00:38:21 +0000
Message-ID: <70593.c542946725@nixpkgs.nixlore.dev>
In-Reply-To: <70593@nixpkgs.nixlore.dev>
References: <70593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70593#issuecomment-542946725
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build pythonPackages.apsw python3Packages.sqlalchemy

Testing these two because I saw build failures when I applied this to release-19.09, not sure if master has the same problem.

I tried to fix those two by bumping to the latest versions, but no luck:

[sqlalchemy test failure](https://gist.github.com/ivan/c94f1814344990b0e2c0427f023372ff)

[apsw test failure](https://gist.github.com/ivan/53c492d49404d8c9628dd4ea95970a5a) / issue: https://github.com/rogerbinns/apsw/issues/275
