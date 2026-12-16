From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-phoenix{,-canary,-development,-ptb,-stable}: init
Date: Wed, 16 Dec 2026 18:21:17 +0000
Message-ID: <600743.c7781183857@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743#issuecomment-7781183857
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@4evy

I am willing to help maintain it, though I've been busy at the moment so I don't know if I could make meaningful contributions at present. But I would be interested in helping resolve issues in the future assuming I do have time.

I support your plan to make it the main `discord` package and move the electron app to an alternate name (would you include an evaluation warning of the change in advance? I'm not super familiar with this). Would you introduce the `discord-electron` (or whatever you decide on) alias in advance and eventually just change the main discord package to be an alias of `discord-phoenix`?

Also, thank you for your work packaging this!
