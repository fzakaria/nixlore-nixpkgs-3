From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: enable dbm support in db dependency
Date: Fri, 10 Feb 2017 10:07:03 +0000
Message-ID: <22611.c278905077@nixpkgs.nixlore.dev>
In-Reply-To: <22611@nixpkgs.nixlore.dev>
References: <22611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22611#issuecomment-278905077
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using it, I'm just interested in our test suites not breaking:
https://bitbucket.org/pypy/pypy/src/fef27077c28608a3010436351821c29686053808/lib-python/2.7/test/test_dbm.py

I suggest you take that question up with pypy folks, or deactivate `test_dbm` under clang if need be.
