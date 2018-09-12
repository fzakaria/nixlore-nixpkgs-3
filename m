From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Wed, 12 Sep 2018 00:03:51 +0000
Message-ID: <38698.c420466670@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420466670
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NixOS 18.09 question is trickier. I have asked @samueldr about an exception on IRC, and I would also like @vcunat's opinion, so I await their judgement. 

For the record [the conversation we had](https://logs.nix.samueldr.com/nixos-dev/2018-09-11#1536690638-1536691453;).

I'm not too hot on changing the semantics of stateVersion == 18.09 so close to the release, but not totally entirely against it. Though, combined with the idea that this is a huge change post-freeze, it's a bit spooky IMHO. My main thinking was seeing how anybody else concerned would react to the backport news, and seeing only agreement I would go for it, *since we're still at the beta stage*. Though, the roadmap makes me think it'll be late beta, and possibly hard to go for it.

Anyway, let's see other opinions on backporting post feature-freeze.
