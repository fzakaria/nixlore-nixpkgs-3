From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: srtp crashes chromium 46.0.2490.71 (latest unstable)
Date: Mon, 16 Nov 2015 14:12:41 +0000
Message-ID: <10555.c157041620@nixpkgs.nixlore.dev>
In-Reply-To: <10555@nixpkgs.nixlore.dev>
References: <10555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10555#issuecomment-157041620
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it has the major disadvantage of not being tested by upstream chromium
developers. I think in the case chromium where we have a solid security
story for bundled dependencies, we should use bundling as it provides more
stability. I have a hunch that we arent saving more than 10% (although
probably far less) build time by providing our own dependencies anyway. It
would be worth investigating what that breakdown actually looks like.
On Mon, Nov 16, 2015 at 6:00 AM aszlig notifications@github.com wrote:

> @wkennington https://github.com/wkennington: Maybe, as said, I have to
> catch up on all those Chromium issues these days anyway, so I'll
> investigate. Using as much system dependencies as possible has the
> advantage that it cuts down build time, so we might want to avoid using
> more bundled dependencies.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/10555#issuecomment-157036712.
