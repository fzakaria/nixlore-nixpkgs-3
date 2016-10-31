From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 31 Oct 2016 19:52:28 +0000
Message-ID: <10851.c257401228@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-257401228
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh:

> Explain what the output of the static analysis means,

[Done](https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-257336499) (see above)

> and how we can fix it

Unfortunately highly depends on each of the Nix expression.  But as soon as you understand how the static analysis works, you can probably figure your-self how to fix it.  Otherwise fill free to ask questions here.

> Add some docs how this can be used by end-users

This is made to be transparent, so technically the only documentation needed to to point people to the right channel / repository-branch, and that would be all.  But for that we need prototype to distribute the content of `security-updates` branch.

> A working demo

@domenkozar and I had a discussion about that almost a month ago.  On my side, I have to fix enough of these issues such that we can reduce the number of recompilation.
