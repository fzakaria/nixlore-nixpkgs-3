From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.4 -> 1.5 (backport)
Date: Sat, 26 Oct 2019 16:27:31 +0000
Message-ID: <71961.c546617816@nixpkgs.nixlore.dev>
In-Reply-To: <71961@nixpkgs.nixlore.dev>
References: <71961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71961#issuecomment-546617816
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does 19.09 require the addOpenGLRunpath dance yet?

In principle I believe so, although LD_LIBRARY_PATH is still getting set in my 19.09 environment and hence this PR is sufficient (and necessary) to get it working.

> it might make sense to just backport #71057

I'm on board with this.
