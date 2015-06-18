From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the pythonPackages.pysftp derivation
Date: Thu, 18 Jun 2015 10:42:55 +0000
Message-ID: <8373.c113104472@nixpkgs.nixlore.dev>
In-Reply-To: <8373@nixpkgs.nixlore.dev>
References: <8373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8373#issuecomment-113104472
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually never tested that use case…

https://pypi.python.org/pypi/pysftp reports it works for python2 and 3, but with the CPython implementation (the one I use).

I’ll change the derivation ASAP to disable it on pypy.
