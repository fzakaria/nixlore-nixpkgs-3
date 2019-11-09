From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.20.23 -> 0.21.16
Date: Sat, 09 Nov 2019 15:19:53 +0000
Message-ID: <73112.c552109544@nixpkgs.nixlore.dev>
In-Reply-To: <73112@nixpkgs.nixlore.dev>
References: <73112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73112#issuecomment-552109544
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar With other committers far more knowledgeable than me about `mpd` already involved in the discussions, I'd rather not be the one to make the final decision of merging one of those PRs. Sorry for the delay! Large rewrites or changes take longer to merge, as fewer people feel qualified to review them.

That said, for now this specific PR appears to not build on ofborg, so I don't think someone will merge it in this state of affairs. The ofborg build logs includes the following, which I guess is the source of the issue.
> meson.build:184: WARNING: Your Boost version 1.67 is known to be buggy, and the MPD build will fail. Please upgrade to Boost 1.68 or later.
