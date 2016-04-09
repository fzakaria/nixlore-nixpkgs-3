From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: 0.12.28 -> 0.12.29
Date: Sat, 09 Apr 2016 23:53:46 +0000
Message-ID: <14565.c207886857@nixpkgs.nixlore.dev>
In-Reply-To: <14565@nixpkgs.nixlore.dev>
References: <14565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14565#issuecomment-207886857
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool! I'll see what I can do. In particular I think we can do away with
all those X dependencies and such, ldd is showing me a very lean set of
dependencies.

On Sat, 2016-04-09 at 16:26 -0700, Marc Scholten wrote:

> Also first thought this package was headless, but later, after
> already running it as a server it turned out it was not.
> When I get the chance I'll take a stab at making a similar factorio-
> server package.
> I was already working on this a few weeks ago, but didn't clean up
> the code yet (@Baughn suggested to share the setup script between the
> two packages because it's mostly the same, this is the main thing
> still to do). You can find it here, in case you'd like to build on
> top of it.
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly or view it on GitHub
