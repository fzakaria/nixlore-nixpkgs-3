From: "desiderius" <desiderius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages: update translationstring 1.1 to 1.3
Date: Wed, 08 Apr 2015 09:25:52 +0000
Message-ID: <7241.c90859461@nixpkgs.nixlore.dev>
In-Reply-To: <7241@nixpkgs.nixlore.dev>
References: <7241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7241#issuecomment-90859461
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures in tests is due to a different behavior between CPython and PyPy.

An issue is open on Bitbucket

https://bitbucket.org/zzzeek/mako/issue/238/2-tests-failed-on-pypy-24-25
