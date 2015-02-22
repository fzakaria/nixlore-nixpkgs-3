From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Static linking haskell binaries?
Date: Sun, 22 Feb 2015 19:43:23 +0000
Message-ID: <6399.c75453429@nixpkgs.nixlore.dev>
In-Reply-To: <6399@nixpkgs.nixlore.dev>
References: <6399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6399#issuecomment-75453429
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the compiler can't build with that setting on Darwin. I didn't know there was any use for it, but I'll investigate later today if necessary 

Sent from my iPhone

> On Feb 22, 2015, at 11:18 AM, Peter Simons notifications@github.com wrote:
> 
> I can re-produce the problem, but I'm not sure what's causing it. If I had to guess, then my money would be on db4cb02#diff-398fce2e9f7a8a55bb55ff6988d6aa08L21, which removed the DYNAMIC_BY_DEFAULT = NO setting from the compiler configuration.
> 
> @joelteon, just out of curiosity, is there any particular reason why you've made that change? Is it required to build on Darwin?
> 
> —
> Reply to this email directly or view it on GitHub.
