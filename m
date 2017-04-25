From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: optionally preserve directory symlinks
Date: Tue, 25 Apr 2017 13:33:33 +0000
Message-ID: <25148.c297031168@nixpkgs.nixlore.dev>
In-Reply-To: <25148@nixpkgs.nixlore.dev>
References: <25148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25148#issuecomment-297031168
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman It would be great to get your input on this.  I can't say I fully understand the implications of the -k parameter here, but I did do some testing without it and my image, at least, seemed to work just fine (and was much smaller).  This patch should, however, preserve the existing behavior by default.
