From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Sat, 29 Jul 2017 00:08:28 +0000
Message-ID: <25980.c318788286@nixpkgs.nixlore.dev>
In-Reply-To: <25980@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#issuecomment-318788286
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm 100% behind merging this and working forward on it. I look forward to seeing the next iteration.

Sweet!

> I would like to have the conversation about expanding bundlerEnv vs. splitting it based on use case etc. Something to find time with @zimbatm on, if we can.

Sounds good. I'll try to make myself available over IRC over the next week or so (I get push-notifications to my phone, so that's actually a pretty reliable way to get a hold of me, assuming I'm not asleep when the notification arrives).

> Separately, I'd love to expand the question of testing - totally agree that the TAP stuff should either conquer or die, and the "oh, not that code" is exactly the guiding principle. If it dies, I would really like there to be a replacement though. (I do think that the testing layer itself is reasonably functional - there's some shell scripts to drive it, but they're just shims around nix-build). Who can we bring in on that?

Not sure about who to bring in. @pikajude has done a bunch of great stuff Ruby-wise, but I haven't seen him in a while, so I don't know how active he is / wants to be. There's the chance that I can help out, but... we both saw how well that worked out here :wink:. Other people might be more responsive on the mailing list, so that might be a good way to drum up support.
