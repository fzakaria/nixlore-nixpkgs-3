From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: specify that *Flags are string lists
Date: Thu, 03 Sep 2015 14:37:01 +0000
Message-ID: <9607.c137468344@nixpkgs.nixlore.dev>
In-Reply-To: <9607@nixpkgs.nixlore.dev>
References: <9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9607#issuecomment-137468344
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lethalman:

> we like lists

Lists are rad - when they're not easily (and worse, quietly) broken by spaces. The current situation seems like the worst of both worlds.

> it's just a string in the end in the builder

Honestly, if I was sure there was no hope of that changing _and_ thought a PR changing *Flags to strings instead would stand a chance, I would have submitted that instead. But people (I remember not who) seemed less than wild about that idea.

I just wanted to hear some consensus on this before I started asking silly questions like: why aren't lists exported as bash arrays, besides the obvious compatibility reasons?
