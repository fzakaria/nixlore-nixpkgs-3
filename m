From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keep building non-dependent derivations even if one fails.
Date: Wed, 10 Feb 2016 21:27:37 +0000
Message-ID: <12925.c182588938@nixpkgs.nixlore.dev>
In-Reply-To: <12925@nixpkgs.nixlore.dev>
References: <12925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12925#issuecomment-182588938
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea if this is a feasible thing to even bring up for discussion. When trying to build master, I was running into #12924. When I fixed `pijul`, a bunch of other unrelated stuff had to build. Nothing depends on `pijul` right now, so there's not a technical reason that I see that would prevent nix from building the other derivations. That way when I fix `pijul`, I'm ready to go, instead of waiting for `qtwebkit` to build, for example.
