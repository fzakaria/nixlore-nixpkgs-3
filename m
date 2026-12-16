From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-phoenix{,-canary,-development,-ptb,-stable}: init
Date: Wed, 16 Dec 2026 18:52:27 +0000
Message-ID: <600743.c7782041807@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743#issuecomment-7782041807
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@4evy

> I've been thinking between `discord-electron` and `discord-legacy`, and I'm _leaning_ towards `discord-electron` since it makes it clear which client it is and we don't really know ***for sure*** what will happen to the Electron version yet (most likely it'll get deprecated later in 2027)

I also prefer `discord-electron` personally for being more descriptive.

> After this PR gets merged, I'm thinking of opening a follow up PR to introduce `discord-electron` and make `pkgs.discord` an alias to it, while leaving `discord-phoenix` as is for now. Then, once Discord officially makes Phoenix the main download, I'll open a PR to switch `pkgs.discord` over to Phoenix, and yeah, I'll definitely include an eval warning for the change

That sounds perfect.
