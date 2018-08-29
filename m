From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 22:32:39 +0000
Message-ID: <45717.c417128535@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417128535
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure what you mean with that commit reference. Is it that buildInputs didn't get renamed to hostInputs? That sounds like a good thing to me....

I am fine not including "host", but having "build" in the name unfortunate. I would have assumed "buildInput" is the build platform or build-time dependency if I didn't know any better.

But, bikeshedding names aside, my point was that the renames only get harder to so best not to kick the can down the road.
