From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: path collision between .pytest_cache
Date: Sat, 01 Sep 2018 09:14:47 +0000
Message-ID: <40259.c417845302@nixpkgs.nixlore.dev>
In-Reply-To: <40259@nixpkgs.nixlore.dev>
References: <40259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40259#issuecomment-417845302
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest could alternatively be called like py.test -p no:cacheprovider $out if we don't want this cache dir created at all.

This approach was attempted as well, however, it would break tests that require the cache.
