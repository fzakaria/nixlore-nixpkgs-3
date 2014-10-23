From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: adding test/test_support.py module in all python versions
Date: Thu, 23 Oct 2014 15:47:07 +0000
Message-ID: <4637.c60260176@nixpkgs.nixlore.dev>
In-Reply-To: <4637@nixpkgs.nixlore.dev>
References: <4637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4637#issuecomment-60260176
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas: we'll need the same change for `3.2`, `3.3` and `3.4` so that difference between those are minimal. I'd also add a comment why we remove those tests and why only one is left alone
