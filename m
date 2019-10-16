From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Wed, 16 Oct 2019 13:18:29 +0000
Message-ID: <71216.c542696039@nixpkgs.nixlore.dev>
In-Reply-To: <71216@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#issuecomment-542696039
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by keeping it out of nixpkgs?

https://github.com/nix-community/NUR is one good option for this

> We can already choose different "versions" of wine

Still, we keep with the announced versions from https://www.winehq.org/

I'm all for pinning an older version, if it fixes a problem, especially if it doesn't require any separate configuration. A demonstration / documentation of the problem would be really helpful, though, ideally as an automated test.
