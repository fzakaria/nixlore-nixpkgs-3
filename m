From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added 'An Anarchist FAQ' (AFAQ) package.
Date: Fri, 29 Dec 2017 18:47:06 +0000
Message-ID: <33141.c354485012@nixpkgs.nixlore.dev>
In-Reply-To: <33141@nixpkgs.nixlore.dev>
References: <33141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33141#issuecomment-354485012
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And if it turns out to make sense to distribute books through Nix, then the political content of the books would be irrelevant.

That would only be true if genuinely no particular criteria were applied to accepting books other than willingness of someone to maintain them. It seems highly improbable to me that that would actually be the case, while distributed systems like Web or IPFS solve this problem by not relying on any single authority for making data publicly accessible.

Distributed systems also work around censorship issue, where some books are acceptable in some jurisdictions but are banned in others.

In other words, hypothetical Nixbooks would never work for political material.

Software for the most part doesn't pose ethical/moral issues in itself and is only concerned about practicality. Games, movies and fiction all also have a practical purpose, that of enjoyment. Political material is inherently different because it incentivizes action in the real world, and divides people into friends and enemies, the latter being more pronounced in radical books like one in this pull request.

Also please note that maintaining something in software distribution has a lot of overhead, because, unlike in Web or IPFS, accepting something requires some top-down effort and that doesn't scale well. Coping with this overhead only makes sense when it has practical advantages.
