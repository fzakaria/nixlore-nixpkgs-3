From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.2.19 -> 0.2.20 (mpris enabled)
Date: Sun, 10 Nov 2019 17:13:24 +0000
Message-ID: <73042.r314629336@nixpkgs.nixlore.dev>
In-Reply-To: <73042@nixpkgs.nixlore.dev>
References: <73042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73042#pullrequestreview-314629336
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cache issue is not Nix-specific, so I would go for upstream.

The dbus start issue seems to be caused by spotifyd not running with X11. Not sure how much of an issue that is as I don't use spotifyd.

@MtP76 what do you think?
