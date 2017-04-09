From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove duplicate `wrapperDir` PATH addition
Date: Sun, 09 Apr 2017 08:08:16 +0000
Message-ID: <24703.c292771278@nixpkgs.nixlore.dev>
In-Reply-To: <24703@nixpkgs.nixlore.dev>
References: <24703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24703#issuecomment-292771278
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0xABAB <notifications@github.com> writes:

> @oxij So, now you are saying that tooling which is as old as UNIX
> itself has changed semantics as opposed to the simpler explanation

... except, its not. And bash does change semantics. Why do you think
autoconf scripts "check shell", i.e. run bash snippets? To check and
work-around old bash behavior.

> that in 1998 you didn't know what you were doing (something which is
> ostensibly true in 2017)? Bold, very bold.

Maybe, maybe not. I got bitten by not having enough quotes in bash
enough times to prefer adding more than strictly required. Now I'm
mildly optimistic about the future of variable assignment in bash.

But how exactly does it hurt to have quotes in there?

Either way, does this has anything to do with this PR?

Can we stop the bikeshedding now and merge?
