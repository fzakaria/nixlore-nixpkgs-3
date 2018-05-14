From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] uclibc: Bump and clean
Date: Mon, 14 May 2018 15:17:30 +0000
Message-ID: <40268.c388854994@nixpkgs.nixlore.dev>
In-Reply-To: <40268@nixpkgs.nixlore.dev>
References: <40268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40268#issuecomment-388854994
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/commit/d0e25d815ce610c34581860abc1269408323ca1e

That is great precedent. I especially wouldn't mind getting rid of xburstutils as importing nixpkgs from all-packages.nix (which it does) is very bad.

>  I don't expect most of those patches going away either due to dead upstreams and things like that.

Actually through things like https://github.com/NixOS/nixpkgs/issues/37056 the hope is at least the patches could be unconditional.

And again, if you want to just remove uclibc, I have no problem with that. In fact, it's nice that since it was cleaned up before removal, if anyone wants (and can justify) adding it back, there's a good starting point to work from.
