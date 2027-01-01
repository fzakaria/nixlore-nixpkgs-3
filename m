From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: clean up hourly by default
Date: Fri, 01 Jan 2027 18:20:40 +0000
Message-ID: <609799.c8287774379@nixpkgs.nixlore.dev>
In-Reply-To: <609799@nixpkgs.nixlore.dev>
References: <609799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609799#issuecomment-8287774379
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau I misunderstood what you meant before, I'm sorry. I now see the asymmetry between snapshot schedule and cleanups. (The asymmetry is derived from upstream.)

With that, I think the option description could be improved indeed, e.g. `Cleanup interval. Time spent suspended does not count toward this interval.` Note that this PR here is not backportable since it changes the default behavior, but an option description adjustment could be. If you feel strongly about it, feel free to post a separate PR. (I am not sure if we have to rename the option itself.)
