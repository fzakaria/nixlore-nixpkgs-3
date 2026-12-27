From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] navidrome-unwrapped: 0.65.0 -> 0.66.0
Date: Sun, 27 Dec 2026 04:31:49 +0000
Message-ID: <607849.c8111933540@nixpkgs.nixlore.dev>
In-Reply-To: <607849@nixpkgs.nixlore.dev>
References: <607849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607849#issuecomment-8111933540
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing upstream doesn't count db breaks as "breaking changes" if not then seems good to me.

yeah other than requiring a full scan all functionality works, and even without a full scan things should continue to work so I *think* it qualifies. Additionally it's a < 1.0.0 release structure so I don't know how much stability users are expecting anyways.
