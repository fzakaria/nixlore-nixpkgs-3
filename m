From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libev: Resolve build problem on OSX 10.9.5
Date: Fri, 08 May 2015 20:01:07 +0000
Message-ID: <7732.c100342091@nixpkgs.nixlore.dev>
In-Reply-To: <7732@nixpkgs.nixlore.dev>
References: <7732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7732#issuecomment-100342091
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I have pushed an update that adds a bit of comment to clarify the
why. Other than that I am waiting for more feed back or for it to be
merged.

On Thu, May 7, 2015 at 9:04 PM, joachifm notifications@github.com wrote:

> You should clarify what you're working around. Leaving it conditional is
> probably a good idea, to avoid unnecessary rebuilds (what I meant to say is
> that getting bogged down in the details of the problem is detrimental if it
> prevents a simple fix, which is what seems to have happened in this case).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7732#issuecomment-100074837.
