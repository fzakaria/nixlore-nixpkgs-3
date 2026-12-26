From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: disallow LLMs for translations of prose
Date: Sat, 26 Dec 2026 16:56:45 +0000
Message-ID: <599954.c8098360033@nixpkgs.nixlore.dev>
In-Reply-To: <599954@nixpkgs.nixlore.dev>
References: <599954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599954#issuecomment-8098360033
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this again.

> Also I'd like to remind you that machine translation software existed long before LLMs using other NLP methods. While "classical" machine translation is somewhat hard to find nowadays, I don't think it's fair to just condemn an entire class of tools just because of LLMs. 
> [...]
> As it currently stands, it is simply too discriminatory to people who do not speak English at a proficient level. If the diff is changed so that only LLM-assisted or automated or "sloppy" responses are banned, then I would be happy with the change. You have to have some leniency for people from other backgrounds who didn't grow up in an English-speaking environment. Not doing so is simply being exclusionary.

My understanding is that, you'd be OK with a policy that would disallow LLM translation, while still allowing other methods, such as NLP.

Under the current proposal, this is already the case. The section "Use of LLM output in prose" specifically disallows *LLMs' output* in prose, not other methods'. Thus, removing the exception for that, does still allow NLP tools.

This was the primary reason I marked this as a draft, I wanted to make sure that I was not overshooting with this PR and disallowed more than just LLMs.

I looked at it again, but I can't really make any changes - this is still exactly what I think it should be. But because not many people seem to care, judging by the number of reactions to this PR so far, I will close this. Not because of the objections (these could potentially be sorted out by finding a majority or escalating to the core team), but because of lack of interest.
