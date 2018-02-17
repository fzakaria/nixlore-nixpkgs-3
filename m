From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Fetch sources
Date: Sat, 17 Feb 2018 22:52:21 +0000
Message-ID: <34755.c366477356@nixpkgs.nixlore.dev>
In-Reply-To: <34755@nixpkgs.nixlore.dev>
References: <34755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34755#issuecomment-366477356
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm The problem with not depending on `stdenv` is that `select` then becomes so trivial that it only wastes space. I would do `attrs.${key}` instead.

Lets discuss the proper name here and then I will steal the fixed eb77c083f28494c1d8e2e0da4f6a4eed60042f2b to #35075 because I really need it there.
