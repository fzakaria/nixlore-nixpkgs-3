From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: 0.35 -> 0.36
Date: Fri, 08 Nov 2019 14:15:18 +0000
Message-ID: <73000.c551843424@nixpkgs.nixlore.dev>
In-Reply-To: <73000@nixpkgs.nixlore.dev>
References: <73000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73000#issuecomment-551843424
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't seem to have been any bumps of mpd since December 2018. So no backport to 19.03.

Okay, in that case I'll better revert the ncmpc bump for now on 19.09. We definitely don't want to bump mpd on the stable branches to 0.21 or apply that patch as it adds a new feature.

Thanks a lot for the explanations and the research! We should bump mpd on master soon. :)
