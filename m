From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.2.19 -> 0.2.20 (mpris enabled)
Date: Sun, 10 Nov 2019 17:59:16 +0000
Message-ID: <73042.c552217939@nixpkgs.nixlore.dev>
In-Reply-To: <73042@nixpkgs.nixlore.dev>
References: <73042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73042#issuecomment-552217939
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cache issue is not Nix-specific, so I would go for upstream.

Will do. If upstream fixes this issue then I would vote for skipping the 0.2.20 version, so as to not break the spotifyd service for people.

> The dbus start issue seems to be caused by spotifyd not running with X11. Not sure how much of an issue that is as I don't use spotifyd.

Definitely an issue since one use case (for example, my use case) is running spotifyd as a headless Spotify Connect client.
