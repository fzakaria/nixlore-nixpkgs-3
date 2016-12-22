From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashplayer: 11.2.202.644 -> 24.0.0.186 [Critical security fix]
Date: Thu, 22 Dec 2016 00:59:28 +0000
Message-ID: <21337.c268690552@nixpkgs.nixlore.dev>
In-Reply-To: <21337@nixpkgs.nixlore.dev>
References: <21337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21337#issuecomment-268690552
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long, @taku0. I'd like to merge this. I think we should delete _11 support, though. Can you test if flashplayer-standalone and the debugger support 24 ok? If yes, I'll merge and backport immediately.
