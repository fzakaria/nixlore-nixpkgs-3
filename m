From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python: package set updates primarily for Python 3.8 support
Date: Thu, 17 Oct 2019 10:12:10 +0000
Message-ID: <71222.c543106061@nixpkgs.nixlore.dev>
In-Reply-To: <71222@nixpkgs.nixlore.dev>
References: <71222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71222#issuecomment-543106061
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind if we revert setuptools to 41.0.0? it does seem to fix the
```
    AttributeError: 'SpecifierSet' object has no attribute 'split'
```
issue
