From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Mon, 17 Jul 2017 18:07:34 +0000
Message-ID: <27394.c315834651@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-315834651
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [started thinking about](https://github.com/jwiegley/hnix/issues/57#issuecomment-311553816) a comment-parsing implementation for the `hnix` parser of the nix language a few days back.

> I do actually like #23505 better than this, if we could find a way to make it more performant...

This indeed looks awesome. Not sure why `self` is passed into `__functor`, looks to me like it makes optimizations kind of hard.
