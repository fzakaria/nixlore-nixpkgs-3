From: "desiderius" <desiderius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psycopg2: 2.5.4 -> 2.6.1
Date: Mon, 22 Feb 2016 11:41:45 +0000
Message-ID: <13034.c187135812@nixpkgs.nixlore.dev>
In-Reply-To: <13034@nixpkgs.nixlore.dev>
References: <13034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13034#issuecomment-187135812
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have updated the commit after installing a local instance of PostgreSQL for running the tests,
- all unit tests pass for Python 2.7 & 3.4,
- one test (of 501) fails for Python 3.5.

I use psycopg2 with Python 3.5 in production without issue until now (in a low write, heavy read situation) so I don't think the failing test is an issue.
